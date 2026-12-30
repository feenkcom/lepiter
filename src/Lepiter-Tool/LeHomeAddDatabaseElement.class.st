Class {
	#name : #LeHomeAddDatabaseElement,
	#superclass : #LeHomeBasicElement,
	#instVars : [
		'buttonElement'
	],
	#category : #'Lepiter-Tool-UI'
}

{ #category : #'private - actions' }
LeHomeAddDatabaseElement >> addNewDatabaseInDirectory: aDirectory [
	| aFileLocator |
	aFileLocator := aDirectory gtWithClosestFileLocatorParent.
	self database addDatabaseFrom: aFileLocator.
	LeDatabasesRegistry defaultLogicalDatabase properties
		addRegisteredDirectory: aFileLocator
]

{ #category : #'private - accessing' }
LeHomeAddDatabaseElement >> buttonElement [
	<return: #BrButton>
	^ buttonElement
]

{ #category : #initialization }
LeHomeAddDatabaseElement >> defaultLayout [
	^ BlFrameLayout new
]

{ #category : #'private - accessing' }
LeHomeAddDatabaseElement >> dialogInitialFolder [
	^ self database dialogInitialFolder
]

{ #category : #initialization }
LeHomeAddDatabaseElement >> initialize [
	super initialize.
	self initializeButtonElement.
	
	self addChildFirst: self buttonElement as: #list.
	
	self addAptitude: (BrLayoutResizerAptitude new
		anyToFitContent: self buttonElement)
]

{ #category : #initialization }
LeHomeAddDatabaseElement >> initializeButtonElement [
	| aDropdownLook |
	buttonElement := BrButton new
		aptitude: BrGlamorousButtonWithIconAndLabelAptitude;
		icon: BrGlamorousVectorIcons add;
		label: 'New Database';
		disable.
		
	aDropdownLook := BrGlamorousWithExplicitDropdownAptitude
			handle: [
				BrButton new
					icon: BrGlamorousVectorIcons add;
					label: 'New Database';
					aptitude: 	BrGlamorousButtonWithIconAndLabelAptitude 
						- BrGlamorousButtonExteriorAptitude ]
			content: [
				BrFileSelector new
					folder: self dialogInitialFolder;
					fileFilterBlock: [ :aFile | aFile isDirectory ];
					okAction: [ :aDirectory :aButton | 
						aDirectory isDirectory
							ifTrue: [
								buttonElement dispatchEvent: (BrDropdownHideWish new anchor: buttonElement).
								self addNewDatabaseInDirectory: aDirectory ] ];
					buttonLabel: 'Add database';
					exact: self extent;
					addAptitude: BrGlamorousPopoverResizableAptitude new;
					padding: (BlInsets all: 20);
					matchParent ].
		
	buttonElement addAptitude: aDropdownLook
]

{ #category : #'private - hooks' }
LeHomeAddDatabaseElement >> onContentUIModelChanged [
	super onContentUIModelChanged.
	self updateElement
]

{ #category : #'private - updating' }
LeHomeAddDatabaseElement >> updateElement [
	self buttonElement enabled: self database isLogicalDatabase.
]
