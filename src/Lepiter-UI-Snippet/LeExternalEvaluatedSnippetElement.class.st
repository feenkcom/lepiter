"
LeExternalEvaluatedSnippetElement is an abstract class that provides common behaviour for snippets that are evaluated in an external process.

"
Class {
	#name : #LeExternalEvaluatedSnippetElement,
	#superclass : #LeEvaluatedSnippetElement,
	#instVars : [
		'snippetBindings',
		'coderModel',
		'server',
		'serverException',
		'languageElement',
		'contentElement'
	],
	#category : #'Lepiter-UI-Snippet-! Views'
}

{ #category : #testing }
LeExternalEvaluatedSnippetElement class >> isAbstract [
	^ self = LeExternalEvaluatedSnippetElement
]

{ #category : #initialization }
LeExternalEvaluatedSnippetElement >> coderEditorElementClass [
	^ GtSourceCoderElement
]

{ #category : #initialization }
LeExternalEvaluatedSnippetElement >> initialize [ 
	super initialize.

	self initializeTextEditor.
	self initializeCoderToolbar.
	self initializeSpawnDownElements.
	
	languageElement := self initializeLanguageElement.
	languageElement constraintsDo: [ :c |
		c frame horizontal alignRight.
		c frame vertical alignTop ].
	
	contentElement := BrFrame new
		hMatchParent;
		vFitContent;
		addChildren: { editorElement. languageElement}.

	self registerSpawnBelowHandler
]

{ #category : #initialization }
LeExternalEvaluatedSnippetElement >> initializeLanguageElement [
	"Initialise the element that displays the language and connection details.
	This is normally a text element, but subclasses may replace it with something else, e.g. a button"

	^ BrLabel new
		aptitude: (BrGlamorousLabelAptitude new glamorousRegularSmallSize
				foreground: self theme label metadataTextForeground);
		margin: (BlInsets top: 5 right: 5);
		text: '<unknown>'
]

{ #category : #initialization }
LeExternalEvaluatedSnippetElement >> initializeTextEditor [

	editorElement := self coderEditorElementClass new 
		padding: (BlInsets top: 5 left: 5 bottom: 5 right: 0).

	editorElement editor 
		addEventHandler: (LeEditorReachedBorderEventHandler new 
			snippetElement: self);
		ensureNoUndoRedoShortcuts
]

{ #category : #initialization }
LeExternalEvaluatedSnippetElement >> initializeTextEditorShortcuts [
	"Initialise the receiver's text editor shortcuts"
	
	editorElement
		"Create New snippet (after the current snippet)"
		addEditorShortcut: LeSnippetSplitSnippetShortcut new;
		"Delete previous character, or merge with previous snippet"
		addEditorShortcut: LeSnippetDeletePreviousShortcut new;
		"Delete next character, or merge with following snippet"
		addEditorShortcut: LeSnippetDeleteNextShortcut new;
		"New Line in LeSnippet"
		addEditorShortcut: BrEditorShortcut lineEnding;
		"Lose focus LeSnippet"
		addEditorShortcut: BrEditorShortcut loseFocus;
		"Indent LeSnippet"
		addEditorShortcut: LeSnippetIndentSnippetShortcut new;
		"Unindent LeSnippet"
		addEditorShortcut: LeSnippetUnindentSnippetShortcut new;
		"Move snippet up"
		addEditorShortcut: LeSnippetMoveSnippetUpShortcut new;
		"Alt-Shift-Down -> Move snippet down"
		addEditorShortcut: LeSnippetMoveSnippetDownShortcut new;
		"Primary-R -> Rename"
		addEditorShortcut: LeSnippetRenameSnippetShortcut new.
]

{ #category : #initialization }
LeExternalEvaluatedSnippetElement >> registerSpawnBelowHandler [
	self
		when: GtPhlowObjectToSpawn
		do: [ :aSpawnEvent | 
			(aSpawnEvent spawnDestination isSpawnBelow
				and: [ aSpawnEvent spawnContainer isNil ])
				ifTrue: [ self
						fireEvent: (GtPhlowObjectToSpawn new
								fromPreviousSpawnEvent: aSpawnEvent;
								spawnContainer: self) ] ]
]

{ #category : #accessing }
LeExternalEvaluatedSnippetElement >> serverStrategy [
	^ self subclassResponsibility
]

{ #category : #accessing }
LeExternalEvaluatedSnippetElement >> snippetContent [
	^ contentElement
]
