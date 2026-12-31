Class {
	#name : #LeDatabaseOverviewAddItem,
	#superclass : #Object,
	#traits : 'TGtSubscription',
	#classTraits : 'TGtSubscription classTrait',
	#instVars : [
		'database'
	],
	#category : #'Lepiter-Tool-Support'
}

{ #category : #converting }
LeDatabaseOverviewAddItem class >> asHomeDatabaseElementInstance [
	^ LeDatabaseOverviewAddCard new
]

{ #category : #'public - adding' }
LeDatabaseOverviewAddItem >> addDB: aDatabase [
	self database addDB: aDatabase.
	self database saveProperties.
]

{ #category : #'public - adding' }
LeDatabaseOverviewAddItem >> addDatabaseFrom: aDirectory [
	self database
		databasesDo: [ :each | 
			each localStoreRootDirectory
				ifNotNil: [ :root | root resolve = aDirectory resolve ifTrue: [ ^ self ] ] ].
	self addDB: (LeLocalStoreLoad current loadAndMonitorFrom: aDirectory)
]

{ #category : #announcer }
LeDatabaseOverviewAddItem >> announcer [
	<return: #Announcer>
	^ self database announcer
]

{ #category : #converting }
LeDatabaseOverviewAddItem >> asContentUIModel [
	^ LeDatabaseOverviewAddItemViewModel new content: self
]

{ #category : #'api - accessing' }
LeDatabaseOverviewAddItem >> database [
	<return: #LeLogicalDatabase>
	^ database
]

{ #category : #'api - accessing' }
LeDatabaseOverviewAddItem >> database: aLogicalDatabase [

	self 
		assert: [ aLogicalDatabase isLogicalDatabase ] 
		description: [ 'I can be used only for logical database instances' ].

	database := aLogicalDatabase
]

{ #category : #'api - accessing' }
LeDatabaseOverviewAddItem >> databasesToDisplayDo: aBlock [
	self database databasesToDisplayDo: aBlock
]

{ #category : #accessing }
LeDatabaseOverviewAddItem >> dialogInitialFolder [
	| aParentDirectory |
	self
		databasesToDisplayDo: [ :eachDatabase | 
			eachDatabase localStoreRootDirectory
				ifNotNil: [ :aDirectory | aDirectory exists ifTrue: [ aParentDirectory := aDirectory parent ] ] ].

	^ aParentDirectory ifNil: [ FileLocator documents ]
]

{ #category : #'api - testing' }
LeDatabaseOverviewAddItem >> isLogicalDatabase [
	^ self database isLogicalDatabase
]

{ #category : #accessing }
LeDatabaseOverviewAddItem >> localStoreRootDirectory [
	^ self database localStoreRootDirectory
]

{ #category : #building }
LeDatabaseOverviewAddItem >> newKnowledgeBaseSelectorFor: aButton [
	| selector |
	selector := BrFileSelector new
			folder: self dialogInitialFolder;
			fileFilterBlock: [ :entry | entry isDirectory ];
			buttonLabel: 'Add knowledge base';
			buttonId: #'lepiter-confirm-add-knowledge-base';
			okAction: [ :directory | 
				directory isDirectory
					ifTrue: [ self addDatabaseFrom: directory gtWithClosestFileLocatorParent.
						aButton dispatchEvent: (BrDropdownHideWish new anchor: aButton) ] ];
			yourself.
	^ BrVerticalPane new
		exact: 464 @ 400;
		cellSpacing: 5;
		padding: (BlInsets all: 10);
		addChild: (BrLabel new
					aptitude: BrGlamorousMetadataLabelAptitude new;
					margin: (BlInsets
							top: 0
							left: 5
							bottom: 5
							right: 0);
					text: 'Select the directory')
			as: #header;
		addChild: selector;
		addAptitude: BrGlamorousPopoverResizableAptitude new;
		yourself
]
