Class {
	#name : #LeExportResourceAssemblerExamples,
	#superclass : #Object,
	#category : #'Lepiter-Export-Resources - Examples'
}

{ #category : #private }
LeExportResourceAssemblerExamples >> assembleOutsideUIProcess: anAssembler [
	"Assemble in a future: from a UI process an assembler assembles one after the other.
	Return the LeExportResourcesAssemblyError signalled, if any."

	^ ([ [ anAssembler assemble.
		nil ]
		on: LeExportResourcesAssemblyError
		do: [ :anError | anError return: anError ] ] asAsyncFuture
		await: (AsyncFutureExecutionConfiguration new lowPriority; yourself)) wait
]

{ #category : #asserting }
LeExportResourceAssemblerExamples >> assertIsPng: aFileReference [
	self assert: aFileReference exists.
	self
		assert: (aFileReference binaryReadStreamDo: [ :aStream | aStream next: 8 ])
		equals: #[137 80 78 71 13 10 26 10]
]

{ #category : #asserting }
LeExportResourceAssemblerExamples >> assertNoFailureIn: anAssemblyErrorOrNil [
	self
		assert: anAssemblyErrorOrNil isNil
		description: [ anAssemblyErrorOrNil messageText ]
]

{ #category : #examples }
LeExportResourceAssemblerExamples >> concurrentAssembly [
	"Example figures assembled as three futures at once: each is a PNG."

	<gtExample>
	<return: #LeExportResources>
	| resources |
	resources := self exampleSnippetResources.
	self assert: (resources asArray allSatisfy: [ :each | each canAssembleConcurrently ]).

	self
		assertNoFailureIn: (self
				assembleOutsideUIProcess: (LeExportResourcesAssembler new
						resources: resources;
						maxConcurrency: 3)).

	resources do: [ :each |
		self assert: each state isAssembledState.
		self assert: each state isFailure not.
		self assertIsPng: each reference ].
	^ resources
]

{ #category : #examples }
LeExportResourceAssemblerExamples >> concurrentAssemblyLikeSerial [
	"Assembling concurrently gives the same figures as one after the other."

	<gtExample>
	<return: #LeExportResources>
	| serial concurrent |
	serial := self exampleSnippetResources.
	LeExportResourcesAssembler new
		resources: serial;
		maxConcurrency: 1;
		assemble.
	concurrent := self concurrentAssembly.

	serial asArray
		with: concurrent asArray
		do: [ :aSerial :aConcurrent |
			self
				assert: (aSerial reference binaryReadStreamDo: [ :aStream | aStream upToEnd ])
				equals: (aConcurrent reference binaryReadStreamDo: [ :aStream | aStream upToEnd ]) ].
	^ concurrent
]

{ #category : #examples }
LeExportResourceAssemblerExamples >> concurrentAssemblyRecordsErrors [
	"A failure while assembling one resource is recorded on it; the others are assembled."

	<gtExample>
	<return: #LeExportResources>
	| resources failing error |
	resources := self exampleSnippetResources.
	failing := LeExportFailingExampleResource new.
	resources addResource: failing.

	error := self
			assembleOutsideUIProcess: (LeExportResourcesAssembler new
					resources: resources;
					maxConcurrency: 2).

	self assert: (error isKindOf: LeExportResourcesAssemblyError).
	self assert: error failures size equals: 1.
	self assert: error failures first key equals: failing.
	self assert: failing state isFailure.
	self assert: failing state exception messageText equals: 'An expected failure'.
	(resources asArray copyWithout: failing)
		do: [ :each | self assert: each state isAssembledState ].
	^ resources
]

{ #category : #accessing }
LeExportResourceAssemblerExamples >> exampleSnippetResources [
	"The resources an export discovers for three example snippets, not assembled yet,
	with their figures in a memory file system. The examples' figures do not depend on
	identity hashes or time, so two exports give the same bytes."

	| resources visitor |
	resources := LeExportResources new.
	visitor := LeExportVisitor new
			context: (LeExportContext new
					resources: resources;
					fileStore: LeExportMemoryStore new).
	#(#figureOfNumber #figureOfString #figureOfArray)
		do: [ :aSelector |
			(LeExampleSnippet new
				exampleBehaviorName: self class name;
				exampleSelector: aSelector;
				previewExpanded: true;
				previewHeight: 100;
				yourself) acceptVisitor: visitor ].
	self assert: resources size equals: 3.
	^ resources
]

{ #category : #'examples - figures' }
LeExportResourceAssemblerExamples >> figureOfArray [
	"A figure source for the concurrency examples"

	<gtExample>
	<return: #Array>
	^ #(1 2 3)
]

{ #category : #'examples - figures' }
LeExportResourceAssemblerExamples >> figureOfNumber [
	"A figure source for the concurrency examples"

	<gtExample>
	<return: #SmallInteger>
	^ 42
]

{ #category : #'examples - figures' }
LeExportResourceAssemblerExamples >> figureOfString [
	"A figure source for the concurrency examples"

	<gtExample>
	<return: #ByteString>
	^ 'Lepiter export'
]

{ #category : #examples }
LeExportResourceAssemblerExamples >> optionalCachedPreview [
	<gtExample>
	| resource cache output resources |
	cache := FileSystem memory root / 'cached.png'.
	cache binaryWriteStreamDo: [ :out | out nextPutAll: #[1 2 3] ].
	resource := LeExportTextSnippetExampleAnnotationResource new
			reference: cache;
			path: (Path from: 'preview.png').
	resources := LeExportResources new.
	resources addResource: resource.
	self assert: resource isOptionalResource.
	LeExportResourcesAssembler new
		resources: resources;
		assemble.
	self assert: resource isOptionalResource.
	output := FileSystem memory root / 'output'.
	output ensureCreateDirectory.
	LeExportResourcesDirectorySaver new
		resources: resources;
		rootDirectory: output;
		save.
	self assert: output children isEmpty.
	resource beRequiredResource.
	self assert: resource isOptionalResource not.
	LeExportResourcesAssembler new
		resources: resources;
		assemble.
	self assert: resource state isReady.
	resource beRequiredResource.
	self assert: resource state isReady.
	LeExportResourcesDirectorySaver new
		resources: resources;
		rootDirectory: output;
		save.
	self assert: (output / 'preview.png') exists.
	resource beProblemMessage: 'Test failure'.
	resource beRequiredResource.
	self assert: resource state isFailure.
	^ resource
]
