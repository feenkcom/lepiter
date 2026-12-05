Extension { #name : #LePage }

{ #category : #'*Lepiter-Markdown' }
LePage >> exportAsMarkdownInBackgroundFrom: aButton [
	"Export as a low-priority future, outside the UI process and below GT's own tools, so that the
	UI stays responsive and an export can be stopped from the tools (e.g. the Monitor).
	The promise is registered with aButton: a scripter waits for it, and closing the button's pane
	cancels it. When done, spawn the result from aButton, or the exception if the export failed."

	| tempDir promise |
	tempDir := GtTemporaryDirectory new.
	aButton disable.
	promise := [ LeMarkdownPageExporter exportPage: self to: tempDir reference ] asAsyncFuture
			await: self markdownExportConfiguration.
	promise
		then: [ :output |
			output optionAt: GtTemporaryDirectory put: tempDir.
			self spawn: output from: aButton ]
		otherwise: [ :anException | self spawn: anException freeze from: aButton ].
	aButton enqueueTask: (BlPromiseTask new promise: promise).
	aButton fireEvent: (BrAsyncElementFutureScheduledEvent new futurePromise: promise).
	^ promise
]

{ #category : #'*Lepiter-Markdown' }
LePage >> gtMarkdownLocalExportActionFor: anAction [
	<gtAction>
	self database ifNil: [ ^ anAction noAction ].
	self database isDatabase ifFalse: [ ^ anAction noAction ].

	^ anAction button
		label: 'Export as Markdown';
		tooltip: 'Export the page into a Markdown format and store locally';
		priority: 11;
		target: LePageActionTarget;
		icon: BrGlamorousVectorIcons save;
		action: [ :aButton | self exportAsMarkdownInBackgroundFrom: aButton ]
]

{ #category : #'*Lepiter-Markdown' }
LePage >> markdownExportConfiguration [
	^ AsyncFutureExecutionConfiguration new
		customGroup: #LepiterMarkdownExport;
		lowPriority;
		yourself
]

{ #category : #'*Lepiter-Markdown' }
LePage >> spawn: anObject from: aButton [
	aButton
		enqueueTask: (BlTaskAction new
				action: [ aButton enable.
					aButton phlow spawnObject: anObject ])
]
