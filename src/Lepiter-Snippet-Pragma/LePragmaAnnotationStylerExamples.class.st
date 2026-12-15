"
Examples for gtPragma annotation styling.
"
Class {
	#name : #LePragmaAnnotationStylerExamples,
	#superclass : #Object,
	#category : #'Lepiter-Snippet-Pragma'
}

{ #category : #examples }
LePragmaAnnotationStylerExamples >> assertForegroundOfButtonLabel: text hasColor: color [
	| buttonLabel scripter buttonAttribute buttonElement attributes |
	attributes := text attributesAt: 1.
	buttonAttribute := attributes
			detect: [ :each | each class = GtButtonAttribute ]
			ifNone: [ self assert: false description: 'Missing button attribute' ].
	buttonElement := buttonAttribute stencil asElement.
	scripter := BlScripter new element: buttonElement.
	buttonLabel := scripter elementWithoutParent label.
	self assertForegroundOfText: buttonLabel hasColor: color
]

{ #category : #examples }
LePragmaAnnotationStylerExamples >> assertForegroundOfText: text hasColor: expectedColor [
	| aTheme textColor foregroundAttribute attributes |
	aTheme := BlTheme default.
	attributes := text attributesAt: 1.
	foregroundAttribute := attributes
			detect: [ :each | each class = BlTextForegroundAttribute ]
			ifNone: [ self assert: false description: 'Missing foreground attribute' ].
	textColor := foregroundAttribute paint blocResolveColorForTheme: aTheme.
	self assert: textColor equals: (expectedColor blocResolveColorForTheme: aTheme)
]

{ #category : #examples }
LePragmaAnnotationStylerExamples >> attributesOfExistingPragmaAnnotation [
	<gtExample>
	<return: #BlText>
	| text attributes |
	text := self textOfSnippetWithPragmaAnnotation.
	attributes := text attributesAt: 1.
	self
		assert: (attributes anySatisfy: [ :each | each class = BrTextAdornmentDynamicAttribute ]).
	self
		assert: (attributes
				anySatisfy: [ :each | each class = GtCachedTextExpandButtonAttribute ]).
	self assertForegroundOfText: text hasColor: BlTheme default markup foreground.
	self assertForegroundOfButtonLabel: text hasColor: BlTheme default link color.
	^ attributes
]

{ #category : #'examples - registration' }
LePragmaAnnotationStylerExamples >> registrationIsIdempotent [
	<gtExample>
	<return: #OrderedCollection>
	| stylers stylersBefore completions completionsBefore |
	stylers := LeSnippetStylerVisitor additionalStylers.
	stylersBefore := stylers copy.
	completions := LeContentCompletionVisitor additionalCompletionVisitors.
	completionsBefore := completions copy.
	[ LePragmaAnnotationStyler
		initialize;
		initialize.
	LePragmaAnnotationCompletionVisitor
		initialize;
		initialize.
	self assert: (stylers occurrencesOf: LePragmaAnnotationStyler) equals: 1.
	self assert: (completions occurrencesOf: LePragmaAnnotationCompletionVisitor) equals: 1 ]
		ensure: [ stylers
				removeAll;
				addAll: stylersBefore.
			completions
				removeAll;
				addAll: completionsBefore ].
	^ stylers

]

{ #category : #examples }
LePragmaAnnotationStylerExamples >> styleExpandedPragmaAnnotation [
	<gtExample>
	<return: #BlText>
	| text attributes expandedAttribute |
	text := self textOfSnippetWithExpandedPragmaAnnotation.
	attributes := text attributesAt: 1.
	self assertForegroundOfText: text hasColor: BlTheme default markup foreground.
	self
		assert: (attributes anySatisfy: [ :each | each class = BrTextAdornmentDynamicAttribute ]).
	self
		assert: (attributes
				anySatisfy: [ :each | each class = GtCachedTextExpandButtonAttribute ]).

	expandedAttribute := attributes
			detect: [ :each | each class = GtCachedTextExpandButtonAttribute ]
			ifNone: [ self assert: false description: 'Missing expanded attribute' ].
	self assert: expandedAttribute isExpanded.

	self assertForegroundOfButtonLabel: text hasColor: BlTheme default link color.

	^ text
]

{ #category : #examples }
LePragmaAnnotationStylerExamples >> styleMissingPragmaAnnotation [
	<gtExample>
	<return: #BlText>
	| attributes text |
	text := self textOfSnippetWithMissingPragmaAnnotation.
	attributes := text attributesAt: 1.

	self assertForegroundOfText: text hasColor: BlTheme default link errorColor.

	self
		assert: (attributes anySatisfy: [ :each | each class = BrTextAdornmentDynamicAttribute ]).
	self
		assert: (attributes
				anySatisfy: [ :each | each class = GtCachedTextExpandButtonAttribute ]) not.

	self
		assertForegroundOfButtonLabel: text
		hasColor: BlTheme default link errorColor.

	^ text
]

{ #category : #examples }
LePragmaAnnotationStylerExamples >> textOfSnippetWithExpandedPragmaAnnotation [
	<gtExample>
	| string text annotation snippetViewModel styler snippet anAst |
	string := '{{gtPragma:gtView|expanded=true}}'.
	anAst := LeParser parse: string.
	annotation := (anAst // LePragmaAnnotationNode) anyOne.
	self assert: annotation notNil.
	snippet := LeTextSnippet new string: string.
	text := snippet text.

	snippetViewModel := snippet asSnippetViewModel.
	styler := LeSnippetStyler new snippetViewModel: snippetViewModel.
	styler style: text ast: anAst.
	^ text
]

{ #category : #examples }
LePragmaAnnotationStylerExamples >> textOfSnippetWithMissingPragmaAnnotation [
	<gtExample>
	| string text annotation snippetViewModel styler snippet anAst |
	string := '{{gtPragma:doesNotExistPragma}}'.
	anAst := LeParser parse: string.
	annotation := (anAst // LePragmaAnnotationNode) anyOne.
	self assert: annotation notNil.
	snippet := LeTextSnippet new string: string.
	text := snippet text.

	snippetViewModel := snippet asSnippetViewModel.
	styler := LeSnippetStyler new snippetViewModel: snippetViewModel.
	styler style: text ast: anAst.
	^ text
]

{ #category : #examples }
LePragmaAnnotationStylerExamples >> textOfSnippetWithPragmaAnnotation [
	<gtExample>
	| string text annotation snippetViewModel styler snippet anAst |
	string := '{{gtPragma:gtView}}'.
	anAst := LeParser parse: string.
	annotation := (anAst // LePragmaAnnotationNode) anyOne.
	self assert: annotation notNil.
	snippet := LeTextSnippet new string: string.
	text := snippet text.

	snippetViewModel := snippet asSnippetViewModel.
	styler := LeSnippetStyler new snippetViewModel: snippetViewModel.
	styler style: text ast: anAst.
	^ text
]
