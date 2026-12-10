Class {
	#name : #LeExportResourcesAssembler,
	#superclass : #Object,
	#traits : 'TLeExportResourcesAssembler + TLeExportResourceVisitor',
	#classTraits : 'TLeExportResourcesAssembler classTrait + TLeExportResourceVisitor classTrait',
	#instVars : [
		'resources',
		'condition',
		'maxConcurrency'
	],
	#classVars : [
		'DefaultMaxConcurrency'
	],
	#category : #'Lepiter-Export-Resources - Builders'
}

{ #category : #settings }
LeExportResourcesAssembler class >> defaultMaxConcurrency [
	"How many example figures new assemblers assemble at once, unless told otherwise
	(#maxConcurrency:). Exporters create their own assemblers: setting this is how to opt in,
	e.g. LeExportResourcesAssembler defaultMaxConcurrency: 4."

	<return: #Integer>
	^ DefaultMaxConcurrency ifNil: [ LepiterConstants exportMaxConcurrency ]
]

{ #category : #settings }
LeExportResourcesAssembler class >> defaultMaxConcurrency: anIntegerOrNil [
	"Nil restores LepiterConstants class>>#exportMaxConcurrency."

	self
		assert: [ anIntegerOrNil isNil or: [ anIntegerOrNil isInteger and: [ anIntegerOrNil >= 1 ] ] ]
		description: [ 'Concurrency must be nil or a positive integer' ].
	DefaultMaxConcurrency := anIntegerOrNil
]

{ #category : #assembling }
LeExportResourcesAssembler >> assemble [
	"Optional resources are not activated by discovery or assembly.
	Resources rendered in their own scripter space (example figures) are assembled
	by up to #effectiveMaxConcurrency futures; the others one after the other."

	| workers concurrent |
	workers := self effectiveMaxConcurrency.
	concurrent := OrderedCollection new.
	resources
		do: [ :each |
			(each isOptionalResource not and: [ condition canAssemble: each ])
				ifTrue: [ (workers > 1 and: [ each canAssembleConcurrently ])
						ifTrue: [ concurrent add: each ]
						ifFalse: [ each acceptVisitor: self ] ] ].
	self assembleConcurrently: concurrent workers: workers
]

{ #category : #'private - assembling' }
LeExportResourcesAssembler >> assembleConcurrently: aCollection workers: aNumberOfWorkers [
	"Assemble aCollection as low-priority futures in a group of aNumberOfWorkers workers of
	their own (#figuresConfigurationFor:), and wait for all of them. Failures are recorded on their
	resources and signalled once all are done. If I am interrupted (e.g. the export is cancelled),
	the figures not yet done are cancelled.
	An example may run while another example's view is still loading: examples whose figures
	depend on global state that other examples change should be exported with #maxConcurrency: 1."

	| asyncResources asyncPromises allFailures |
	aCollection ifEmpty: [ ^ self ].
	asyncResources := aCollection asArray.
	asyncPromises := asyncResources
			collect: [ :each | 
				[ self assembleSafely: each ] asAsyncFuture
					await: (self figuresConfigurationFor: aNumberOfWorkers) ].
	allFailures := OrderedCollection new.
	[ asyncResources
		with: asyncPromises
		do: [ :aResource :aPromise | 
			| aResult |
			aResult := aPromise wait.
			(aResult isKindOf: Exception)
				ifTrue: [ aResource beAssembledException: aResult.
					allFailures add: aResource -> aResult ] ] ]
		ifCurtailed: [ asyncPromises do: [ :each | each cancelHard ] ].
	self signalFailures: allFailures
]

{ #category : #'private - assembling' }
LeExportResourcesAssembler >> assembleSafely: aResource [
	"Assemble aResource in a future. What would open a debugger there (an unhandled error
	or warning, a halt) is recorded on the resource and answered instead."

	^ [ aResource acceptVisitor: self.
		nil ]
		on: UnhandledException
		do: [ :anUnhandledException |
			| anException |
			anException := self originalExceptionOf: anUnhandledException.
			aResource beAssembledException: anException.
			anUnhandledException return: anException ]
]

{ #category : #'api - initialization' }
LeExportResourcesAssembler >> condition: aTLeExportAssembleResourceCondition [
	self
		assert: [ aTLeExportAssembleResourceCondition isNotNil ]
		description: [ 'Resource condition must be non-nil' ].

	condition := aTLeExportAssembleResourceCondition
]

{ #category : #accessing }
LeExportResourcesAssembler >> effectiveMaxConcurrency [
	"A UI process never waits for workers: a debugger or a UI action deferred by a worker
	would in turn wait for the UI process. From there everything is assembled one after
	the other."

	<return: #Integer>
	^ self isActiveProcessUIProcess
		ifTrue: [ 1 ]
		ifFalse: [ maxConcurrency ]
]

{ #category : #'private - assembling' }
LeExportResourcesAssembler >> figuresConfigurationFor: aNumberOfWorkers [
	"Figures are assembled at low priority, below GT's own tools, in a futures group of their own,
	one per number of workers, so that its workers bound how many are assembled at once
	(a group keeps its workers)."

	^ AsyncFutureExecutionConfiguration new
		customGroup: 'Lepiter export figures (' , aNumberOfWorkers printString , ')';
		lowPriority;
		maxAmountOfWorkers: aNumberOfWorkers;
		yourself
]

{ #category : #'gt - extensions' }
LeExportResourcesAssembler >> gtResourcesFor: aView [
	<gtView>
	resources ifNil: [ ^ aView empty ].
	^ aView forward
		title: 'Resources';
		priority: 15;
		object: [ resources ];
		view: #gtResourcesFor:
]

{ #category : #initialization }
LeExportResourcesAssembler >> initialize [
	super initialize.
	
	condition := LeExportResourceReadyCondition new.
	maxConcurrency := self class defaultMaxConcurrency
]

{ #category : #testing }
LeExportResourcesAssembler >> isActiveProcessUIProcess [
	| anActiveProcess |
	anActiveProcess := Processor activeProcess.
	BlParallelUniverse all
		do: [ :eachUniverse |
			eachUniverse
				uiProcessDo: [ :aProcess | aProcess == anActiveProcess ifTrue: [ ^ true ] ] ].
	^ UIManager default uiProcess == anActiveProcess
]

{ #category : #accessing }
LeExportResourcesAssembler >> maxConcurrency [
	<return: #Integer>
	^ maxConcurrency
]

{ #category : #'api - initialization' }
LeExportResourcesAssembler >> maxConcurrency: anInteger [
	"How many example figures to assemble at once; 1 assembles everything one after the other."

	self
		assert: [ anInteger isInteger and: [ anInteger >= 1 ] ]
		description: [ 'Concurrency must be a positive integer' ].

	maxConcurrency := anInteger
]

{ #category : #'private - assembling' }
LeExportResourcesAssembler >> originalExceptionOf: anUnhandledException [
	"An UnhandledError wraps the error or warning nobody handled; a Halt is its own."

	^ (anUnhandledException isKindOf: UnhandledError)
		ifTrue: [ anUnhandledException exception ]
		ifFalse: [ anUnhandledException ]
]

{ #category : #'api - initialization' }
LeExportResourcesAssembler >> resources: aLeExportResources [
	self
		assert: [ aLeExportResources isNotNil ]
		description: [ 'Resources must be non-nil' ].
	self
		assert: [ resources isNil ]
		description: [ 'Resources must be initialized only once' ].
	
	resources := aLeExportResources
]

{ #category : #'private - assembling' }
LeExportResourcesAssembler >> signalFailures: aCollection [
	"Signal the failures of resources assembled concurrently (resource -> exception), once all
	are done (LeExportResourcesAssemblyError is resumable)."

	aCollection ifEmpty: [ ^ self ].
	(LeExportResourcesAssemblyError new failures: aCollection asOrderedCollection) signal
]

{ #category : #visiting }
LeExportResourcesAssembler >> visitExportElementSnippetResource: aResource [
	| aSnippetElement anExporter |
	
	aResource reference exists ifTrue: [
		"Do not compute twice"
		aResource beReadyState.
		^ self
	].
	
	aResource beAssemblingState.
	
	"Prepare element"
	aSnippetElement := aResource element.
	
	"Export"
	anExporter := LeElementToPngExporter new
		element: aSnippetElement;
		fileReference: aResource reference;
		height: aResource height;
		export.
		
	aSnippetElement snippetElement exception ifNotNil: [ :anException | 
		aResource reference exists
			ifFalse: [ aResource beAssembledException: anException ]
			ifTrue: [ aResource beAssembledInadequateOutput: anException ].
		^ self ].
		
	aResource reference exists ifTrue: [
		aResource beAssembledState.
		^ self
	].
	
	"Export failure"
	aResource beAssembledProblemMessage: 'Problem during export'
]

{ #category : #visiting }
LeExportResourcesAssembler >> visitExportExampleSnippetResource: aResource [
	| aMethod anExample anExporter |
	aResource reference exists ifTrue: [
		"Do not compute twice"
		aResource beReadyState.
		^ self
	].
	
	aResource beAssemblingState.
	
	aMethod := aResource snippet referencedExample compiledMethod.
	
	aMethod ifNil: [ 
		aResource beAssembledProblemMessage: ('Compiled method does not exist {1}'
			format: { aResource snippet referencedExample }).
		^ self
	].
	
	anExample := aMethod gtExample.
	
	anExample ifNil: [ 
		aResource beAssembledProblemMessage: ('Compiled method is not an example {1}'
			format: { aResource snippet referencedExample }).
		^ self
	].
	
	"Export"
	anExporter := LeExampleToPngExporter new
		fileReference: aResource reference;
		example: anExample;
		height: aResource height;
		previewSelector: aResource previewShowSelector;
		withScripter;
		export.
		
	aResource reference exists ifTrue: [
		aResource beAssembledState.
		^ self
	].
	
	"Export failure"
	aResource beAssembledProblemMessage: 'Problem during export'
]

{ #category : #visiting }
LeExportResourcesAssembler >> visitExportSlideResource: aResource [
	| anElement anExporter |
	aResource reference exists ifTrue: [
		"Do not compute twice"
		aResource beReadyState.
		^ self
	].
	
	aResource beAssemblingState.
	
	"Prepare slide element"
	[
		anElement := aResource slide asElement
	] on: Error do: [ :anException | 
		aResource beAssembledException: anException.
		^ self
	].
	
	"Export"
	anExporter := LeElementToPngExporter new
		element: anElement;
		fileReference: aResource reference;
		height: aResource height;
		export.
	
	aResource reference exists ifTrue: [
		aResource beAssembledState.
		^ self
	].
	
	"Export failure"
	aResource beAssembledProblemMessage: 'Problem during export'
]

{ #category : #visiting }
LeExportResourcesAssembler >> visitExportSnippetElementResource: aResource [
	| aSnippetElement anExporter |
	aResource reference exists ifTrue: [
		"Do not compute twice"
		aResource beReadyState.
		^ self
	].
	
	aResource beAssemblingState.
	
	"Prepare element"
	aSnippetElement := aResource element.
	
	"Export"
	anExporter := LeElementToPngExporter new
		element: aSnippetElement;
		fileReference: aResource reference;
		height: aResource height;
		export.
		
	aResource reference exists ifTrue: [
		aResource beAssembledState.
		^ self
	].
	
	"Export failure"
	aResource beAssembledProblemMessage: 'Problem during export'
]

{ #category : #visiting }
LeExportResourcesAssembler >> visitExportTextSnippetExampleAnnotationResource: aResource [
	| anExample anExporter |
	aResource reference exists ifTrue: [
		"Do not compute twice"
		aResource beReadyState.
		^ self
	].
	
	aResource beAssemblingState.
	
	aResource canExampleBeExecuted ifFalse: [ 
		aResource state isFailure ifTrue: [ ^ self ].
		aResource beAssembledProblemMessage: ('Example cannot be executed {1}'
			format: { aResource annotation printString }).
		^ self
	].
	
	anExample := aResource example.
	
	"Export"
	anExporter := LeExampleToPngExporter new
		fileReference: aResource reference;
		example: anExample;
		height: aResource height;
		previewSelector: aResource previewShowSelector;
		withScripter;
		export.
		
	aResource reference exists ifTrue: [
		aResource beAssembledState.
		^ self
	].
	
	"Export failure"
	aResource beAssembledProblemMessage: 'Problem during export'
]
