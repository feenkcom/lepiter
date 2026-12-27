"
I find the invalid annotations of a text snippet for {{gtClass:LeInvalidAnnotationsModelVisitor}}. I find the malformed annotations and the ones left open myself, as the parser keeps them as errors; my component {{gtClass:LeInvalidAnnotationsAnnotationsVisitor}} checks the example annotations.
"
Class {
	#name : #LeInvalidAnnotationsTextVisitor,
	#superclass : #Object,
	#traits : 'TLeExtensibleContentNodeVisitor + TSmaCCCompositeVisitor + (TLeContentNodeVisitor - {#acceptNode:})',
	#classTraits : 'TLeExtensibleContentNodeVisitor classTrait + TSmaCCCompositeVisitor classTrait + TLeContentNodeVisitor classTrait',
	#instVars : [
		'invalidAnnotations',
		'visitors',
		'visitorMap'
	],
	#category : #'Lepiter-Validator-Visitors'
}

{ #category : #accessing }
LeInvalidAnnotationsTextVisitor class >> defaultComponentVisitorClasses [
	^ {LeInvalidAnnotationsAnnotationsVisitor}
]

{ #category : #accessing }
LeInvalidAnnotationsTextVisitor >> invalidAnnotations [
	^ invalidAnnotations
]

{ #category : #accessing }
LeInvalidAnnotationsTextVisitor >> invalidAnnotations: anInvalidAnnotationsResult [
	invalidAnnotations := anInvalidAnnotationsResult
]

{ #category : #visiting }
LeInvalidAnnotationsTextVisitor >> visitDocumenterAnnotation: aDocumenterAnnotation [
	"The parser keeps an annotation with a typo in its name or in a parameter, or with an unknown parameter, as an error: the page shows its raw text"

	aDocumenterAnnotation annotation isErrorNode
		ifTrue: [ self invalidAnnotations addMalformedAnnotation: aDocumenterAnnotation ].
	^ self visitContent: aDocumenterAnnotation
]

{ #category : #visiting }
LeInvalidAnnotationsTextVisitor >> visitSmaCCError: anError [
	"An annotation left open ({{ without }}) is an error that holds its start: the page shows its raw text"

	(anError source includesSubstring: '{{')
		ifTrue: [ self invalidAnnotations addMalformedAnnotation: anError ].
	^ self visitSmaCCParseNode: anError
]
