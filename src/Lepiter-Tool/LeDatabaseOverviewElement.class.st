Class {
	#name : #LeDatabaseOverviewElement,
	#superclass : #LeHomeBasicElement,
	#instVars : [
		'listElement'
	],
	#category : #'Lepiter-Tool-UI'
}

{ #category : #initialization }
LeDatabaseOverviewElement >> defaultLayout [
	^ BlFrameLayout new
]

{ #category : #initialization }
LeDatabaseOverviewElement >> initialize [
	super initialize.
	self initializeListElement.
	
	self addChildFirst: self listElement as: #list.
	
	self addAptitude: (BrLayoutResizerAptitude new
		inherit: self listElement)
]

{ #category : #initialization }
LeDatabaseOverviewElement >> initializeListElement [
	listElement := BrFlowList new
			stencil: [ :aModel | aModel asHomeDatabaseElement ]
]

{ #category : #'private - accessing' }
LeDatabaseOverviewElement >> listElement [
	<return: #BrFlowList>
	^ listElement
]

{ #category : #'private - hooks' }
LeDatabaseOverviewElement >> onContentUIModelChanged [
	super onContentUIModelChanged.
	self updateElement.
]

{ #category : #'private - announcement handling' }
LeDatabaseOverviewElement >> onDatabaseAdded: anAnnouncement [
	self enqueueTask: (BlTaskAction new action: [ 
		self updateElement ]).
]

{ #category : #'private - announcement handling' }
LeDatabaseOverviewElement >> onDatatabaseRemoved: anAnnouncement [
	self enqueueTask: (BlTaskAction new action: [ 
		self updateElement ]).
]

{ #category : #'private - subscriptions' }
LeDatabaseOverviewElement >> subscribeToContent [
	super subscribeToContent.

	self database weak 
		when: LeDatabasesAddedAnnouncement 
			send: #onDatabaseAdded: 
			to: self;
		when: LeDatabaseUnloadAnnouncement
			send: #onDatatabaseRemoved:
			to: self.
]

{ #category : #'private - subscriptions' }
LeDatabaseOverviewElement >> unsubscribeFromContent [
	super unsubscribeFromContent.

	self database unsubscribe: self
]

{ #category : #'private - updating' }
LeDatabaseOverviewElement >> updateElement [
	| anArray |

	anArray := Array streamContents: [ :aStream | 
		self database databasesToDisplayDo: [ :aDatabase | 
			aStream nextPut: aDatabase ].
		self database isLogicalDatabase ifTrue: [ 
			aStream nextPut: (LeDatabaseOverviewAddItem new database: self database) ] ].

	self listElement items: (anArray collect: [ :eachItem | eachItem asContentUIModel ])
]
