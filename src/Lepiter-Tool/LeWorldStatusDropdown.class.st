"
LeWorldStatusDropdown provides a traffic light style button that provides a quick indication of the status of the (logical) database in LeWorld:

Red = something wrong - the monitor isn't running or there are corrupt files.
Yellow = there's unsaved pages (which is normal for a while)
Green = running and everything saved.

Pressing the button provides a detailed view of the cause of the current status.

LeWorldStatusDropdown listens directly to the database for page changes and to the monitor for page saves, rather than relying on the monitor for all information to help catch the case where the monitor may not be receiving announcements from the DB for whatever reason.

"
Class {
	#name : #LeWorldStatusDropdown,
	#superclass : #BrFrame,
	#instVars : [
		'leWorldElement',
		'dropdownElement',
		'currentDropdownContent',
		'listElement',
		'pageChanged',
		'updater'
	],
	#category : #'Lepiter-Tool-UI'
}

{ #category : #accessing }
LeWorldStatusDropdown >> databases [
	| aDatabase |
	aDatabase := leWorldElement ifNotNil: [ :aWorld | aWorld database ].
	aDatabase ifNil: [ ^ #() ].
	^ aDatabase isLogicalDatabase
		ifTrue: [ aDatabase databases ]
		ifFalse: [ {aDatabase} ]
]

{ #category : #'building widgets' }
LeWorldStatusDropdown >> dropdownContent [
	^ currentDropdownContent ifNil: [ 
		currentDropdownContent := self newDropdownContent ].
]

{ #category : #'accessing - elements' }
LeWorldStatusDropdown >> dropdownElement [
	^ dropdownElement
]

{ #category : #testing }
LeWorldStatusDropdown >> hasPendingChanges [
	"Answer a boolean indicating whether any database has pending changes"

	^ leWorldElement database 
		ifNotNil: [ :aDatabase |
			aDatabase localSyncMonitorStatus hasPendingChanges ]
		ifNil: [ false ]
]

{ #category : #initialization }
LeWorldStatusDropdown >> initialize [
	super initialize.
	pageChanged := false.
	
	self viewModel: BrWidgetModel new.
	self hFitContent.
	self vFitContent.
	
	self initializeDropdownElement.
	updater := BrElementUpdater new
		postponedDuration: 100 milliSeconds;
		element: self selector: #updateContent.
	
	self addChild: self dropdownElement as: #dropdown.
	
	self addAptitude: (BrLayoutResizerAptitude new
		anyToFitContent: self).
		
	self dropdownElement 
		when: GtPhlowObjectToSpawn 
		do: [ :anEvent | 
			anEvent isConsumed ifFalse: [
					self phlow spawnOrShowObject: anEvent object ] ]

]

{ #category : #initialization }
LeWorldStatusDropdown >> initializeDropdownElement [
	dropdownElement := self newButton
		label: self tooltip;
		addAptitude: (BrGlamorousWithExplicitDropdownAptitude
			handle: [ self newDropdownButton ]
			content: [ self reusedDropdownContent ])
]

{ #category : #accessing }
LeWorldStatusDropdown >> leWorldElement [
	^ leWorldElement
]

{ #category : #accessing }
LeWorldStatusDropdown >> leWorldElement: aLeWorld [

	leWorldElement ifNotNil: [ 
		leWorldElement announcer unsubscribe: self.
		leWorldElement database unsubscribe: self ].
	
	leWorldElement := aLeWorld.
	leWorldElement announcer
		when: LeWorldElementDatabaseChanged 
		send: #onDatabaseChanged
		to: self.
	leWorldElement announcer
		when: LeWorldElementDatabaseRemoved
		send: #onDatabaseRemoved:
		to: self.
	
	"It is possible to add the element to a world that already has a database"
	self onDatabaseChanged.
]

{ #category : #'building widgets' }
LeWorldStatusDropdown >> newButton [
	^ BrButton new
		icon: self statusIcon;
		aptitude: BrGlamorousButtonWithIconAptitude 
			- BrGlamorousButtonExteriorAptitude
]

{ #category : #'building widgets' }
LeWorldStatusDropdown >> newDropdownButton [
	^ BrButton new
		icon: self statusIcon;
		label: self tooltip;
		aptitude: BrGlamorousButtonWithIconAptitude - BrGlamorousButtonWithLabelTooltipAptitude2
				- BrGlamorousButtonExteriorAptitude
]

{ #category : #'building widgets' }
LeWorldStatusDropdown >> newDropdownContent [
	listElement := self newListElement.
	^ BrVerticalPane new
		exact: 600 @ 400;
		cellSpacing: 5;
		padding: (BlInsets
				top: 10
				left: 10
				bottom: 5
				right: 10);
		addChild: (BrLabel new
					aptitude: BrGlamorousMetadataLabelAptitude new;
					margin: (BlInsets left: BrColumn defaultCellSpacing);
					text: 'Lepiter knowledge bases')
			as: #header;
		addChild: listElement;
		addAptitude: BrGlamorousWithVerticalResizerAptitude
				+ BrGlamorousWithHorizontalResizerAptitude new beLeft;
		yourself
]

{ #category : #'building widgets' }
LeWorldStatusDropdown >> newListElement [
	^ (self newListViewFor: GtPhlowEmptyView new)
		asElementDo: [ :e | e ]
]

{ #category : #'building widgets' }
LeWorldStatusDropdown >> newListViewFor: aView [
	^ aView columnedList
		title: 'Databases';
		items: [ self databases ];
		column: 'Database' text: [ :aDatabase | aDatabase databaseName ];
		column: 'Local Sync'
			icon: [ :aDatabase | aDatabase localSyncMonitorStatus statusWidget ]
			width: 200
]

{ #category : #callbacks }
LeWorldStatusDropdown >> onDatabaseChanged [

	self registerDatabaseEvents.
	self updateWidget
]

{ #category : #callbacks }
LeWorldStatusDropdown >> onDatabaseMonitorUpdate [

	pageChanged := self hasPendingChanges.
	self updateWidget
]

{ #category : #callbacks }
LeWorldStatusDropdown >> onDatabaseRemoved: anAnnouncement [ 
	anAnnouncement database ifNotNil: [ :aKnowledgeBase |
		aKnowledgeBase unsubscribe: self.
		aKnowledgeBase databases
			select: [ :db | db monitor isNotNil ]
			thenDo: [ :db |
				db monitor unsubscribe: self ] ]
]

{ #category : #callbacks }
LeWorldStatusDropdown >> onLogicalDatabaseReloaded [
	
	pageChanged := self hasPendingChanges.
	self updateWidget
]

{ #category : #callbacks }
LeWorldStatusDropdown >> onPageChanged: anAnnouncement [ 

	pageChanged ifTrue: [ ^ self ].
	pageChanged := true.
	self updateWidget.

]

{ #category : #private }
LeWorldStatusDropdown >> registerDatabaseEvents [
	leWorldElement database ifNotNil: [ :database |
		database weak when: LeSnippetContentChanged send: #onPageChanged: to: self.
		database weak when: LeContentTreeChanged send: #onPageChanged: to: self.
		database weak when: LeDatabasePageAdded send: #onPageChanged: to: self.
		database weak when: LeDatabasePageRemoved send: #onPageChanged: to: self.
		database weak when: LePageTitleChanged send: #onPageChanged: to: self.
		
		database weak when: LeLogicalDatabaseReloaded send: #onLogicalDatabaseReloaded to: self.
		self databases
			select: [ :db | db monitor isNotNil ]
			thenDo: [ :db |
				db monitor weak
					when: LeStoreMonitorAnnouncement
					send: #onDatabaseMonitorUpdate 
					to: self ] ].
]

{ #category : #updating }
LeWorldStatusDropdown >> requestUpdate [
	self updater ifNotNil: [ :anUpdater | 
		anUpdater requestUpdate ]
]

{ #category : #'building widgets' }
LeWorldStatusDropdown >> reusedDropdownContent [
	| dropdown |

	dropdown := self dropdownContent.
	^ dropdown removeFromParent
]

{ #category : #private }
LeWorldStatusDropdown >> statusBackgroundColorFor: aMonitorStatus [
	(aMonitorStatus isNil or: [ aMonitorStatus isErrorStatus ])
		ifTrue: [ ^ self theme status errorBackgroundColor ].
	aMonitorStatus hasPendingChanges
		ifTrue: [ ^ self theme status failureBackgroundColor ].
	^ self theme status successBackgroundColor
]

{ #category : #private }
LeWorldStatusDropdown >> statusIcon [
	| aDatabase |
	aDatabase := leWorldElement ifNotNil: [ :aWorld | aWorld database ].
	^ self
		statusIconFor: (aDatabase ifNotNil: [ aDatabase localSyncMonitorStatus ])
]

{ #category : #private }
LeWorldStatusDropdown >> statusIconFor: aMonitorStatus [
	| aColor |
	aColor := self statusBackgroundColorFor: aMonitorStatus.
	^ [ BrGlamorousVectorIcons database create
		background: aColor;
		yourself ] asStencil
]

{ #category : #private }
LeWorldStatusDropdown >> tooltip [
	^ 'Lepiter KnowledgeBase Status'
]

{ #category : #updating }
LeWorldStatusDropdown >> updateContent [
	dropdownElement icon: self statusIcon.
	listElement ifNotNil: [ listElement phlow update ]
]

{ #category : #updating }
LeWorldStatusDropdown >> updateWidget [
	"The updater keeps at most one update pending, so repeated database changes
	do not pile up tasks, e.g. in a world whose space never runs them"

	self requestUpdate
]

{ #category : #accessing }
LeWorldStatusDropdown >> updater [
	^ updater
]
