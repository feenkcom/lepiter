"
I find the invalid annotations of the text snippets of a page (see {{gtClass:LePageValidatorInvalidAnnotationsResult}}): {{gtMethod:LeInvalidAnnotationsModelVisitor>>#invalidAnnotationsInPage:}}.
"
Class {
	#name : #LeInvalidAnnotationsModelVisitor,
	#superclass : #Object,
	#traits : 'TLeModelVisitor',
	#classTraits : 'TLeModelVisitor classTrait',
	#instVars : [
		'invalidAnnotations'
	],
	#category : #'Lepiter-Validator-Visitors'
}

{ #category : #accessing }
LeInvalidAnnotationsModelVisitor >> invalidAnnotations [
	^ invalidAnnotations
		ifNil: [ invalidAnnotations := LePageValidatorInvalidAnnotationsResult new ]
]

{ #category : #api }
LeInvalidAnnotationsModelVisitor >> invalidAnnotationsInPage: aPage [
	self invalidAnnotations targetPage: aPage.
	aPage acceptVisitor: self.
	^ self invalidAnnotations
]

{ #category : #visiting }
LeInvalidAnnotationsModelVisitor >> visitTextSnippet: aLeTextSnippet [
	| snippetVisitor |
	snippetVisitor := LeInvalidAnnotationsTextVisitor new.
	snippetVisitor invalidAnnotations: self invalidAnnotations.
	snippetVisitor acceptNode: aLeTextSnippet ast.

	^ self visitTextualSnippet: aLeTextSnippet
]
