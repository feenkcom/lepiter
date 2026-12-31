Class {
	#name : #LeWorldStatusDropdownExamples,
	#superclass : #Object,
	#category : #'Lepiter-Tool-Examples'
}

{ #category : #examples }
LeWorldStatusDropdownExamples >> addKnowledgeBaseFromFolder [
	<gtExample>
	<return: #LeLogicalDatabase>
	| fixture logical item folder |
	fixture := LeInMemoryDatabaseExamples new.
	logical := LeLogicalDatabase primaryDB: (fixture emptyDatabaseNamed: 'Primary').
	[ item := LeDatabaseOverviewAddItem new database: logical.
	self assert: item dialogInitialFolder equals: fixture storeRootDirectory.
	folder := (item dialogInitialFolder / 'Notes') ensureCreateDirectory.
	item addDatabaseFrom: folder.
	self assert: logical registeredDBs size equals: 1.
	self assert: logical registeredDBs first localStoreRootDirectory equals: folder.
	self assert: logical registeredDBs first monitor isRunning.
	item addDatabaseFrom: folder.
	self assert: logical registeredDBs size equals: 1 ]
		ensure: [ logical databasesDo: #stopMonitoring ].
	^ logical
]

{ #category : #examples }
LeWorldStatusDropdownExamples >> databaseStatusBadges [
	<gtExample>
	<return: #BrVerticalPane>
	| panel database colors |
	panel := BrVerticalPane new
			fitContent;
			cellSpacing: 5.
	colors := panel theme status.
	database := LeDatabase new monitor: LeLocalStoreMonitor new.
	{LeLocalSyncMonitorCleanStatus new -> colors successBackgroundColor.
		LeLocalSyncPendingChangesStatus new -> colors failureBackgroundColor.
		LeLocalSyncMissingMonitorStatus new -> colors errorBackgroundColor.
		(LeLocalSyncMonitorStoppedStatus forDatabase: database)
			-> colors errorBackgroundColor.
		(LeLocalSyncCorruptedFilesStatus forDatabase: database)
			-> colors errorBackgroundColor}
		do: [ :each | 
			| widget badge |
			widget := each key statusWidget.
			badge := (widget query // #'local-sync-status') anyOne.
			self assert: badge text asString equals: each key shortName.
			self assert: badge background equals: each value asBlBackground.
			panel addChild: widget ].
	^ panel
]

{ #category : #examples }
LeWorldStatusDropdownExamples >> databaseStatusIcons [
	<gtExample>
	<return: #BrHorizontalPane>
	| aDropdown aStatus colors aRow emptyIcon |
	aDropdown := LeWorldStatusDropdown new.
	colors := aDropdown theme status.
	aStatus := LeLocalSyncLogicalDatabaseMonitorStatus new.
	aRow := BrHorizontalPane new fitContent.
	emptyIcon := (aDropdown statusIconFor: aStatus) create.
	self assert: emptyIcon background isTransparent.
	aRow addChild: emptyIcon.
	{LeLocalSyncMonitorCleanStatus new -> colors successBackgroundColor.
		LeLocalSyncPendingChangesStatus new -> colors failureBackgroundColor.
		LeLocalSyncMissingMonitorStatus new -> colors errorBackgroundColor}
		do: [ :each | 
			| anIcon |
			aStatus addDatabaseStatus: each key.
			anIcon := (aDropdown statusIconFor: aStatus) create.
			self assert: (anIcon geometry isKindOf: BlSvgPath).
			self assert: anIcon children isEmpty.
			self assert: anIcon background equals: each value asBlBackground.
			aRow addChild: anIcon ].
	^ aRow
]

{ #category : #examples }
LeWorldStatusDropdownExamples >> emptyDropdown [
	<gtExample>
	<return: #BrVerticalPane>
	| dropdown content header list firstColumn |
	dropdown := self withoutDatabase.
	content := dropdown dropdownContent.
	header := content childNamed: #header.
	self assert: header text asString equals: 'Lepiter knowledge bases'.
	list := (content query // BrColumnedList) anyOne.
	self assert: list items isEmpty.
	content forceLayout.
	firstColumn := (list query // BrLabel) all first.
	self assert: header bounds inSpace left equals: firstColumn bounds inSpace left.
	dropdown updateContent.
	self assert: (dropdown dropdownContent childNamed: #header) == header.
	^ content
]

{ #category : #examples }
LeWorldStatusDropdownExamples >> withoutDatabase [
	<gtExample>
	<return: #LeWorldStatusDropdown>
	| aDropdown anIcon |
	aDropdown := LeWorldStatusDropdown new.
	aDropdown updateContent.
	aDropdown forceLayout.
	anIcon := (aDropdown dropdownElement query // #icon) anyOne.
	self assert: anIcon extent equals: 0 @ 0.
	self assert: anIcon background isTransparent.
	^ aDropdown
]
