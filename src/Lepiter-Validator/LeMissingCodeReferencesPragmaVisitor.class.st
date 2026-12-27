"
I report the `{{gtPragma:}}` annotations of a text snippet that name a pragma no method of the image uses: their list of methods is empty.

I am a component of {{gtClass:LeMissingCodeReferencesTextVisitor}}: pragma annotations come from their own parser, so the component that visits the other annotations, {{gtClass:LeMissingCodeReferencesAnnotationsVisitor}}, does not get them.
"
Class {
	#name : #LeMissingCodeReferencesPragmaVisitor,
	#superclass : #LePragmaParseNodeVisitor,
	#traits : 'TSmaCCComponentVisitor + (TLePragmaParseNodeVisitor - {#acceptNode:})',
	#classTraits : 'TSmaCCComponentVisitor classTrait + TLePragmaParseNodeVisitor classTrait',
	#instVars : [
		'composite'
	],
	#category : #'Lepiter-Validator-Visitors'
}

{ #category : #testing }
LeMissingCodeReferencesPragmaVisitor >> isUsedPragma: aPragmaAnnotation [
	"Whether some method of the image has the pragma that the annotation names. An annotation that names no pragma names nothing that could be missing."

	^ aPragmaAnnotation pragmaName
		ifNil: [ true ]
		ifNotNil: [ :aName | 
			(Symbol findInterned: aName)
				ifNil: [ false ]
				ifNotNil: [ :aSymbol | (Pragma allNamed: aSymbol) notEmpty ] ]
]

{ #category : #visiting }
LeMissingCodeReferencesPragmaVisitor >> visitPragmaAnnotation: aPragmaAnnotation [
	super visitPragmaAnnotation: aPragmaAnnotation.
	(self isUsedPragma: aPragmaAnnotation)
		ifFalse: [ self composite missingReferences addMissingPragmaAnnotation: aPragmaAnnotation ]
]
