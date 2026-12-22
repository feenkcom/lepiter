"
Examples for initial Markdown delimiter hiding and cursor-driven revealing in LeSnippetStylerVisitor.
"
Class {
	#name : #LeSnippetStylerVisitorExamples,
	#superclass : #Object,
	#category : #'Lepiter-UI-Snippet-Examples'
}

{ #category : #asserting }
LeSnippetStylerVisitorExamples >> assertDelimitersIn: source size: delimiterSize showMarkup: showMarkup [
	| text styler visitor delimiterIndices contentIndices editor cursorAttribute |
	text := source asRopedText.
	styler := LeSnippetStyler new
			snippetViewModel: LeTextSnippet new asSnippetViewModel;
			showMarkup: showMarkup;
			yourself.
	visitor := styler visitorForText: text.
	visitor
		styleAutoHiding: (1 to: delimiterSize)
		and: (text size - delimiterSize + 1 to: text size)
		whenOutside: (1 to: text size).
	delimiterIndices := (1 to: delimiterSize)
			, (text size - delimiterSize + 1 to: text size).
	contentIndices := delimiterSize + 1 to: text size - delimiterSize.
	delimiterIndices
		do: [ :index | 
			self
				assert: ((text attributesAt: index)
						anySatisfy: [ :attribute | 
							(attribute isKindOf: BrTextAdornmentDynamicAttribute)
								and: [ attribute shouldReplace ] ])
				equals: showMarkup not ].
	contentIndices
		do: [ :index | 
			self
				assert: ((text attributesAt: index)
						anySatisfy: [ :attribute | attribute isKindOf: BrTextAdornmentDynamicAttribute ])
						not ].
	self assert: text asString equals: source.
	showMarkup
		ifTrue: [ self
				assert: (text
						hasAttributeSuchThat: [ :attribute | attribute isKindOf: BrTextCursorDynamicAttribute ])
						not.
			^ text ].
	text
		findAttributesSuchThat: [ :attribute | attribute isKindOf: BrTextCursorDynamicAttribute ]
		indicesDo: [ :start :end :attribute | cursorAttribute := attribute ].
	self assert: cursorAttribute notNil.
	editor := BrEditor new
			text: text;
			yourself.
	editor cursors add: (BrTextEditorSingleCursor at: delimiterSize + 1).
	cursorAttribute enterAction value: editor.
	self
		assert: (text
				hasAttributeSuchThat: [ :attribute | 
					(attribute isKindOf: BrTextAdornmentDynamicAttribute)
						and: [ attribute shouldReplace ] ]) not.
	editor cursors first position: 0.
	cursorAttribute leaveAction value: editor.
	delimiterIndices
		do: [ :index | 
			self
				assert: ((text attributesAt: index)
						anySatisfy: [ :attribute | 
							(attribute isKindOf: BrTextAdornmentDynamicAttribute)
								and: [ attribute shouldReplace ] ]) ].
	self assert: text asString equals: source.
	^ text
]

{ #category : #asserting }
LeSnippetStylerVisitorExamples >> assertMarkdownFileLink: aSource clickLabel: aClickLabel opens: aFile atLine: aLine highlights: aString [
	| styler styledText editor scripter button tool reference ranges range |
	styler := LeLocalFileSnippetStyler new
			rootDirectory: aFile parent;
			snippetViewModel: LeTextSnippet new asSnippetViewModel;
			yourself.
	styledText := styler privateStyle: aSource asRopedText.
	self assert: styledText asString equals: aSource.
	editor := BrEditor new
			aptitude: BrGlamorousRegularEditorAptitude;
			beReadOnlyWithSelection;
			hExact: 800;
			vFitContent;
			text: styledText;
			yourself.
	scripter := BlScripter new element: editor.
	button := (editor query // BrButton) anyOne.
	self assert: button label asString equals: 'Source'.
	button
		when: GtPhlowObjectToSpawn
		do: [ :event | 
			tool := event tool.
			event consumed: true ].
	scripter
		clickStep: [ :step | 
			step
				label: aClickLabel;
				id: #'lepiter--external-link' ].
	self assert: (tool isKindOf: GtInspectorTool).
	reference := tool object.
	self assert: (reference isKindOf: GtFileReferenceWithRanges).
	self assert: reference fullName equals: aFile asAbsolute fullName.
	self assert: reference firstStartLine equals: aLine.
	ranges := reference highlightedRanges.
	self assert: ranges size equals: 1.
	range := ranges first.
	self
		assert: (reference contents copyFrom: range startIndex to: range endIndex)
		equals: aString.
	^ scripter
]

{ #category : #examples }
LeSnippetStylerVisitorExamples >> boldDelimitersAreHiddenInitially [
	<gtExample>
	<return: #BlText>
	^ self
		assertDelimitersIn: '**something**'
		size: 2
		showMarkup: false
]

{ #category : #examples }
LeSnippetStylerVisitorExamples >> codeSpansUseThemeCodeFont [
	<gtExample>
	<return: #BlText>
	| aTheme aCodeFont aSource aText aStyler |
	aTheme := BrGlamorousDarkTheme new.
	aCodeFont := BlFont new
			familyName: 'Menlo';
			fontSize: 23;
			yourself.
	aTheme editor defaultCodeFont: aCodeFont.
	aSource := 'Some `inlineCode` here.', String lf, String lf, '```text', String lf, 'fencedCode', String lf, '```'.
	aText := aSource asRopedText.
	aText defaultFont: aTheme editor defaultTextFont.
	aStyler := LeSnippetStyler new
			snippetViewModel: LeTextSnippet new asSnippetViewModel;
			yourself.
	aStyler privateStyle: aText.
	#('inlineCode' 'fencedCode') do: [ :aMarker |
		| aStyle |
		aStyle := BlTextFontAndStyleBuilder new.
		(aText attributesAt: (aSource findString: aMarker)) do: [ :anAttribute |
			anAttribute applyOnFontAndStyleBuilder: aStyle theme: aTheme ].
		self assert: aStyle resolvedFontFamilyName equals: aCodeFont familyName.
		self assert: aStyle resolvedFontSize value equals: aCodeFont fontSize value ].
	^ aText
]

{ #category : #examples }
LeSnippetStylerVisitorExamples >> doubleBacktickCodeDelimitersAreHiddenInitially [
	<gtExample>
	<return: #BlText>
	^ self
		assertDelimitersIn: '``something``'
		size: 2
		showMarkup: false
]

{ #category : #examples }
LeSnippetStylerVisitorExamples >> inlineCodeDelimitersAreHiddenInitially [
	<gtExample>
	<return: #BlText>
	^ self
		assertDelimitersIn: '`something`'
		size: 1
		showMarkup: false
]

{ #category : #examples }
LeSnippetStylerVisitorExamples >> italicDelimitersAreHiddenInitially [
	<gtExample>
	<return: #BlText>
	^ self
		assertDelimitersIn: '*something*'
		size: 1
		showMarkup: false
]

{ #category : #examples }
LeSnippetStylerVisitorExamples >> markdownFileLineRangeParser [
	<gtExample>
	| parser |
	parser := LeRangedFileLinkResolver parser.
	self
		assert: (parser parse: 'src/code.rs:44')
		equals: 'src/code.rs' -> (44 to: 44).
	self
		assert: (parser parse: 'file:///src/build:8/code.rs:44-46')
		equals: 'file:///src/build:8/code.rs' -> (44 to: 46).
	self assert: (parser parse: 'src/code.rs:44-') isPetit2Failure.
	^ parser
]

{ #category : #examples }
LeSnippetStylerVisitorExamples >> markdownFileLinkSelectsInclusiveRange [
	<gtExample>
	| file source contents |
	file := FileReference newTempFilePrefix: 'lepiter source) ' suffix: '.txt'.
	[ file
		writeStreamDo: [ :stream | stream nextPutAll: (String crlf join: #('Éléments' 'Second' 'Troisième')) ].
	source := '[Source](<' , file asZnUrl asString , ':2-3>)'.
	contents := file contents.
	^ self
		assertMarkdownFileLink: source
		clickLabel: 'Open the selected source range'
		opens: file
		atLine: 2
		highlights: (contents
				copyFrom: (contents intervalOfLine: 2) first
				to: (contents intervalOfLine: 3) last) ] ensure: [ file ensureDelete ]
]

{ #category : #examples }
LeSnippetStylerVisitorExamples >> markdownFileLinkSelectsLine [
	<gtExample>
	| file source |
	file := FileReference newTempFilePrefix: 'lepiter source ' suffix: '.txt'.
	[ file
		writeStreamDo: [ :stream | stream nextPutAll: (String lf join: #('First' 'Second' 'Third')) ].
	source := '[Source](<' , file basename , ':2>)'.
	^ self
		assertMarkdownFileLink: source
		clickLabel: 'Open the selected source line'
		opens: file
		atLine: 2
		highlights: 'Second' , String lf ] ensure: [ file ensureDelete ]
]

{ #category : #examples }
LeSnippetStylerVisitorExamples >> showMarkupKeepsDelimitersVisible [
	<gtExample>
	<return: #BlText>
	^ self
		assertDelimitersIn: '**something**'
		size: 2
		showMarkup: true
]

{ #category : #examples }
LeSnippetStylerVisitorExamples >> smalltalkCodeBlockKeepsStylingAfterIt [
	<gtExample>
	<return: #BlText>
	| aSource aText aStyler |
	aSource := 'before' , String lf , '```smalltalk' , String lf , 'Object new'
			, String lf , '```' , String lf , 'after **bold**'.
	aText := aSource asRopedText.
	aStyler := LeSnippetStyler new
			snippetViewModel: LeTextSnippet new asSnippetViewModel;
			yourself.
	aStyler privateStyle: aText.
	self
		assert: ((aText attributesAt: (aSource findString: 'Object'))
				anySatisfy: [ :anAttribute | anAttribute isKindOf: BlTextClassLink ]).
	self
		assert: ((aText attributesAt: (aSource findString: 'bold'))
				anySatisfy: [ :anAttribute | anAttribute isKindOf: BlFontWeightAttribute ]).
	^ aText
]
