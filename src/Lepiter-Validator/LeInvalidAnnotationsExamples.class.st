"
I show how {{gtClass:LeInvalidAnnotationsModelVisitor}} finds the annotations of a page that the page cannot show as meant: {{gtExample:LeInvalidAnnotationsExamples>>#invalidAnnotationsResultWithMalformedAnnotations}}, {{gtExample:LeInvalidAnnotationsExamples>>#invalidAnnotationsResultWithInvalidExampleAnnotations}}.
"
Class {
	#name : #LeInvalidAnnotationsExamples,
	#superclass : #Object,
	#category : #'Lepiter-Validator-Examples'
}

{ #category : #examples }
LeInvalidAnnotationsExamples >> emptyInvalidAnnotations [
	"Well-formed annotations, an example with a view of its result, and a link to missing code, which is a missing reference and not an invalid annotation"

	<gtExample>
	<return: #LePageValidatorInvalidAnnotationsResult>
	| invalidAnnotations |
	invalidAnnotations := self
			invalidAnnotationsInText: '
	{{gtClass:Object}} {{gtMethod:Class>>#name}} {{gtPackage:Lepiter-Validator}}
	{{gtExample:LeMissingCodeReferencesExamples>>#emptyMissingReferences|previewShow=#gtViewOverviewFor:|previewHeight=150}}
	{{gtClass:LeMissingClassReference}}
'.

	self assert: invalidAnnotations isNotEmpty not.
	self assert: invalidAnnotations malformedAnnotations size equals: 0.
	self assert: invalidAnnotations exampleAnnotations size equals: 0.

	^ invalidAnnotations
]

{ #category : #accessing }
LeInvalidAnnotationsExamples >> invalidAnnotationsInText: aString [
	^ LeInvalidAnnotationsModelVisitor new
		invalidAnnotationsInPage: (self pageWithText: aString)
]

{ #category : #examples }
LeInvalidAnnotationsExamples >> invalidAnnotationsResultWithInvalidExampleAnnotations [
	"An example annotation of a method that is not an example shows nothing; one whose previewShow= names a view that the class of the example's <return:> does not understand shows an error"

	<gtExample>
	<return: #LePageValidatorInvalidAnnotationsResult>
	| invalidAnnotations |
	invalidAnnotations := self
			invalidAnnotationsInText: '
	{{gtExample:LeMissingCodeReferencesExamples>>#pageWithNoMissingReferences}}
	{{gtExample:LeMissingCodeReferencesExamples>>#emptyMissingReferences|previewShow=#gtLeMissingViewFor:}}
'.

	self assert: invalidAnnotations isNotEmpty.
	self
		assert: (invalidAnnotations exampleAnnotations
				collect: [ :each | each imageObject selector ]) asArray
		equals: #(#pageWithNoMissingReferences #emptyMissingReferences).
	self assert: invalidAnnotations malformedAnnotations size equals: 0.

	^ invalidAnnotations
]

{ #category : #examples }
LeInvalidAnnotationsExamples >> invalidAnnotationsResultWithMalformedAnnotations [
	"A typo in the name of an annotation, a typo in a parameter, a bare parameter and an annotation left open: the page shows their raw text"

	<gtExample>
	<return: #LePageValidatorInvalidAnnotationsResult>
	| invalidAnnotations |
	invalidAnnotations := self
			invalidAnnotationsInText: '
	{{gtClas:Object}}
	{{gtExample:LeMissingCodeReferencesExamples>>#emptyMissingReferences|previewHeigth=150}}
	{{gtExample:LeMissingCodeReferencesExamples>>#emptyMissingReferences|label}}
	then {{gtClass:Object'.

	self assert: invalidAnnotations isNotEmpty.
	self
		assert: (invalidAnnotations malformedAnnotations collect: #source) asArray
		equals: #('{{gtClas:Object}}' '{{gtExample:LeMissingCodeReferencesExamples>>#emptyMissingReferences|previewHeigth=150}}' '{{gtExample:LeMissingCodeReferencesExamples>>#emptyMissingReferences|label}}' '{{gtClass:Object').
	self assert: invalidAnnotations exampleAnnotations size equals: 0.

	^ invalidAnnotations
]

{ #category : #accessing }
LeInvalidAnnotationsExamples >> pageWithText: aString [
	^ (LePage named: 'Test')
		addSnippet: (LeTextSnippet string: aString);
		yourself
]
