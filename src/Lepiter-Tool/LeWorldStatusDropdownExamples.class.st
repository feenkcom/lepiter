Class {
	#name : #LeWorldStatusDropdownExamples,
	#superclass : #Object,
	#category : #'Lepiter-Tool-Examples'
}

{ #category : #examples }
LeWorldStatusDropdownExamples >> databaseStatusIcons [
	<gtExample>
	<return: #BrHorizontalPane>
	| aDropdown aStatus colors aRow |
	aDropdown := LeWorldStatusDropdown new.
	colors := aDropdown theme status.
	aStatus := LeLocalSyncLogicalDatabaseMonitorStatus new.
	aRow := BrHorizontalPane new fitContent.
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
LeWorldStatusDropdownExamples >> withoutDatabase [
	<gtExample>
	<return: #LeWorldStatusDropdown>
	| aDropdown anIcon |
	aDropdown := LeWorldStatusDropdown new.
	aDropdown updateContent.
	anIcon := (aDropdown dropdownElement query // #icon) anyOne.
	self assert: (anIcon geometry isKindOf: BlSvgPath).
	self
		assert: anIcon background
		equals: aDropdown theme status errorBackgroundColor asBlBackground.
	^ aDropdown
]
