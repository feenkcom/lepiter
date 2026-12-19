"
I am a component visitor that writes {{gtClass:LePageAnnotationNode}} as bold text into the Markdown export. I exist only to show in {{gtMethod:LeMarkdownExporterExamples>>#registeredAnnotationVisitor}} that {{gtClass:LeMarkdownTextSnippetVisitor}} asks the registered component visitors for annotations.
"
Class {
	#name : #LeMarkdownPageAnnotationExampleVisitor,
	#superclass : #Object,
	#traits : 'TSmaCCComponentVisitor + (TLeAnnotationParseNodeVisitor - {#acceptNode:})',
	#classTraits : 'TSmaCCComponentVisitor classTrait + TLeAnnotationParseNodeVisitor classTrait',
	#category : #'Lepiter-Markdown-Examples'
}

{ #category : #visiting }
LeMarkdownPageAnnotationExampleVisitor >> visitPageAnnotation: anAnnotation [
	self composite
		replace: anAnnotation parent
		with: '**' , anAnnotation pageName , '**'
]
