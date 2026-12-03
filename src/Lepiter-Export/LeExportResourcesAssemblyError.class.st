"
I am signalled by {{gtMethod:LeExportResourcesAssembler>>#assembleConcurrently:workers:}} when resources assembled concurrently failed. Each failure is recorded on its resource as well ({{gtMethod:TLeExportResource>>#beAssembledException:}}); I hold them as resource -> exception associations.

I am resumable: a caller that wants the export to continue without the failed figures resumes me.
"
Class {
	#name : #LeExportResourcesAssemblyError,
	#superclass : #Error,
	#instVars : [
		'failures'
	],
	#category : #'Lepiter-Export-Resources - Builders'
}

{ #category : #accessing }
LeExportResourcesAssemblyError >> failures [
	"Resource -> exception associations"

	^ failures
]

{ #category : #accessing }
LeExportResourcesAssemblyError >> failures: aCollection [
	failures := aCollection
]

{ #category : #testing }
LeExportResourcesAssemblyError >> isResumable [
	^ true
]

{ #category : #accessing }
LeExportResourcesAssemblyError >> messageText [
	^ messageText
		ifNil: [ String
				streamContents: [ :aStream |
					aStream
						print: failures size;
						nextPutAll: (failures size = 1 ifTrue: [ ' resource' ] ifFalse: [ ' resources' ]);
						nextPutAll: ' failed to assemble'.
					failures
						ifNotEmpty: [ aStream
								nextPutAll: ', first: ';
								nextPutAll: failures first value description ] ] ]
]
