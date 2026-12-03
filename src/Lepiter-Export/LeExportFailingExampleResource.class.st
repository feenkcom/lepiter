"
I am a resource whose assembly always fails. {{gtMethod:LeExportResourceAssemblerExamples>>#concurrentAssemblyRecordsErrors}} uses me to show that a failure in one concurrently assembled resource is recorded on it and does not stop the others.
"
Class {
	#name : #LeExportFailingExampleResource,
	#superclass : #Object,
	#traits : 'TLeExportResource',
	#classTraits : 'TLeExportResource classTrait',
	#category : #'Lepiter-Export-Resources - Examples'
}

{ #category : #visiting }
LeExportFailingExampleResource >> acceptVisitor: aVisitor [
	self beAssemblingState.
	self error: 'An expected failure'
]

{ #category : #testing }
LeExportFailingExampleResource >> canAssembleConcurrently [
	^ true
]

{ #category : #initialization }
LeExportFailingExampleResource >> defaultState [
	^ LeExportResourceState uninitialized
]
