Class {
	#name : #LeDatabaseOverviewAddCard,
	#superclass : #LeHomeBasicElement,
	#instVars : [
		'buttonElement'
	],
	#category : #'Lepiter-Tool-UI'
}

{ #category : #'private - actions' }
LeDatabaseOverviewAddCard >> addNewDatabaseInDirectory: aDirectory [
	| aFileLocator |
	aFileLocator := aDirectory gtWithClosestFileLocatorParent.
	self database addDatabaseFrom: aFileLocator.
	LeDatabasesRegistry defaultLogicalDatabase properties
		addRegisteredDirectory: aFileLocator
]

{ #category : #'private - accessing' }
LeDatabaseOverviewAddCard >> buttonElement [
	<return: #BrButton>
	^ buttonElement
]

{ #category : #initialization }
LeDatabaseOverviewAddCard >> defaultLayout [
	^ BlFrameLayout new
]

{ #category : #'private - accessing' }
LeDatabaseOverviewAddCard >> dialogInitialFolder [
	^ self database dialogInitialFolder
]

{ #category : #initialization }
LeDatabaseOverviewAddCard >> initialize [
	super initialize.
	self initializeButtonElement.

	self addChild: self buttonElement.

	self
		addAptitude: (BrLayoutResizerAptitude new anyToFitContent: self buttonElement)
]

{ #category : #initialization }
LeDatabaseOverviewAddCard >> initializeButtonElement [
	buttonElement := GtPhlowDropdownAction new
			id: #'add-knowledge-base';
			icon: BrGlamorousVectorIcons add;
			label: 'Add knowledge base';
			withDropdownIndicator;
			content: [ :aButton | self database newKnowledgeBaseSelectorFor: aButton ];
			asElement: [ :button | button ] withHostElement: self.
	buttonElement
		disable;
		constraintsDo: [ :c | 
			c frame horizontal alignCenter.
			c frame vertical alignCenter ]
]

{ #category : #'private - hooks' }
LeDatabaseOverviewAddCard >> onContentUIModelChanged [
	super onContentUIModelChanged.
	self updateElement
]

{ #category : #'private - updating' }
LeDatabaseOverviewAddCard >> updateElement [
	self buttonElement enabled: self database isLogicalDatabase.
]
