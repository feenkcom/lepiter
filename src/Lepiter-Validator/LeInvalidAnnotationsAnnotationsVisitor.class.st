"
I am the component of {{gtClass:LeInvalidAnnotationsTextVisitor}} that checks example annotations: the method they name must be an example, and the view their `previewShow=` names must be one the example's result understands.
"
Class {
	#name : #LeInvalidAnnotationsAnnotationsVisitor,
	#superclass : #LeAnnotationParseNodeVisitor,
	#traits : 'TSmaCCComponentVisitor + (TLeAnnotationParseNodeVisitor - {#acceptNode:})',
	#classTraits : 'TSmaCCComponentVisitor classTrait + TLeAnnotationParseNodeVisitor classTrait',
	#instVars : [
		'composite'
	],
	#category : #'Lepiter-Validator-Visitors'
}

{ #category : #testing }
LeInvalidAnnotationsAnnotationsVisitor >> isExampleWithItsPreview: anExampleAnnotation [
	"Whether the annotated method is an example and, when the annotation shows a view of its result with previewShow=, the class its <return:> names understands that view. Without a <return:> naming a class of the image the result is only known by running the example, so its preview is not checked."

	| aMethod aReturnedClass |
	aMethod := anExampleAnnotation imageObject compiledMethod.
	aMethod isGTExampleMethod ifFalse: [ ^ false ].
	anExampleAnnotation previewShowSelector ifNil: [ ^ true ].
	aReturnedClass := self returnedClassOf: aMethod.
	aReturnedClass ifNil: [ ^ true ].
	^ aReturnedClass
		canUnderstand: anExampleAnnotation previewShowSelector asSymbol
]

{ #category : #private }
LeInvalidAnnotationsAnnotationsVisitor >> returnedClassOf: anExampleMethod [
	"The class (or metaclass, for a name that ends with ' class') that the example's <return:> names, or nil"

	| aName aClass |
	aName := (anExampleMethod pragmaAt: #return:)
			ifNil: [ ^ nil ]
			ifNotNil: [ :aPragma | aPragma arguments first asString ].
	(aName endsWith: ' class')
		ifFalse: [ ^ self class environment at: aName asSymbol ifAbsent: [ nil ] ].
	aClass := self class environment
			at: (aName allButLast: 6) asSymbol
			ifAbsent: [ ^ nil ].
	^ aClass class
]

{ #category : #visiting }
LeInvalidAnnotationsAnnotationsVisitor >> visitExampleAnnotation: anExampleAnnotation [
	"An annotation of missing code is a missing reference (see LeMissingCodeReferencesAnnotationsVisitor), not an invalid annotation"

	super visitExampleAnnotation: anExampleAnnotation.
	(anExampleAnnotation doesReferenceExist
		and: [ (self isExampleWithItsPreview: anExampleAnnotation) not ])
		ifTrue: [ self composite invalidAnnotations
				addInvalidExampleAnnotation: anExampleAnnotation ]
]
