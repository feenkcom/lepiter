"
I hold the annotations of a page that the page cannot show as their author meant, found by {{gtClass:LeInvalidAnnotationsModelVisitor}}:
- malformed annotations: a typo in the name of an annotation or of a parameter, an unknown or a bare parameter, or an annotation left open (`{{` without `}}`). The page shows their raw text;
- example annotations that name a method that is not an example (it shows nothing), or whose `previewShow=` names a view that the class the example's `<return:>` names does not understand (the preview shows an error).

An annotation that names missing code is a missing reference, reported by {{gtClass:LeMissingCodeReferencesModelVisitor}}.
"
Class {
	#name : #LePageValidatorInvalidAnnotationsResult,
	#superclass : #Object,
	#instVars : [
		'targetPage',
		'malformedAnnotations',
		'exampleAnnotations'
	],
	#category : #'Lepiter-Validator-Model'
}

{ #category : #adding }
LePageValidatorInvalidAnnotationsResult >> addInvalidExampleAnnotation: anExampleAnnotation [
	exampleAnnotations add: anExampleAnnotation
]

{ #category : #adding }
LePageValidatorInvalidAnnotationsResult >> addMalformedAnnotation: aNode [
	malformedAnnotations add: aNode
]

{ #category : #accessing }
LePageValidatorInvalidAnnotationsResult >> exampleAnnotations [
	^ exampleAnnotations
]

{ #category : #printing }
LePageValidatorInvalidAnnotationsResult >> gtDisplayOn: aStream [
	super gtDisplayOn: aStream.
	targetPage
		ifNotNil: [ aStream nextPut: $(.
			targetPage gtDisplayOn: aStream.
			aStream nextPut: $) ]
]

{ #category : #ui }
LePageValidatorInvalidAnnotationsResult >> gtLiveFor: aView [
	<gtView>
	^ aView forward
		title: 'Page';
		priority: 20;
		object: [ targetPage ];
		view: #gtLiveFor:
]

{ #category : #ui }
LePageValidatorInvalidAnnotationsResult >> gtViewExampleAnnotationsListFor: aView [
	<gtView>
	^ aView list
		title: 'Example annotations';
		priority: 12;
		items: [ exampleAnnotations ];
		itemText: [ :anExampleAnnotation | anExampleAnnotation source ];
		send: [ :anExampleAnnotation | anExampleAnnotation imageObject ]
]

{ #category : #ui }
LePageValidatorInvalidAnnotationsResult >> gtViewMalformedAnnotationsListFor: aView [
	<gtView>
	^ aView list
		title: 'Malformed annotations';
		priority: 10;
		items: [ malformedAnnotations ];
		itemText: [ :aNode | aNode source ]
]

{ #category : #initialization }
LePageValidatorInvalidAnnotationsResult >> initialize [
	super initialize.
	malformedAnnotations := OrderedCollection new.
	exampleAnnotations := OrderedCollection new
]

{ #category : #testing }
LePageValidatorInvalidAnnotationsResult >> isNotEmpty [
	^ malformedAnnotations notEmpty or: [ exampleAnnotations notEmpty ]
]

{ #category : #accessing }
LePageValidatorInvalidAnnotationsResult >> malformedAnnotations [
	^ malformedAnnotations
]

{ #category : #accessing }
LePageValidatorInvalidAnnotationsResult >> targetPage [
	^ targetPage
]

{ #category : #accessing }
LePageValidatorInvalidAnnotationsResult >> targetPage: aPage [
	targetPage := aPage
]
