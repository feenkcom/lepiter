Extension { #name : #LePage }

{ #category : #'*Lepiter-Markdown' }
LePage >> exportAsMarkdownInBackgroundFrom: aButton [
	"Export as a low-priority future, outside the UI process and below GT's own tools, so that the
	UI stays responsive and an export can be stopped from the tools (e.g. the Monitor).
	The promise is registered with aButton: a scripter waits for it, and closing the button's pane
	cancels it. When done, spawn the result from aButton, or the exception if the export failed."

	| aFuture aPromise |
	aButton disable.
	aFuture := [ | aTempDir anOutput |
		aTempDir := GtTemporaryDirectory new.
		anOutput := LeMarkdownPageExporter exportPage: self to: aTempDir reference.
		anOutput optionAt: GtTemporaryDirectory put: aTempDir.
		BlTaskAction
			enqueueElement: aButton
			action: [ aButton enable.
				aButton phlow spawnObject: anOutput ].
		anOutput ] asAsyncFuture.
	aFuture := aFuture
			on: Error
			do: [ :anException | 
				BlTaskAction
					enqueueElement: aButton
					action: [ aButton enable.
						aButton phlow spawnObject: (GtPhlowExceptionFreezer freeze: anException) ].
				anException ].
	aPromise := aFuture await: self markdownExportConfiguration.
	aButton enqueueTask: (BlPromiseTask new promise: aPromise).
	aButton
		fireEvent: (BrAsyncElementFutureScheduledEvent new futurePromise: aPromise).
	^ aPromise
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
		action: [ :aButton | self exportAsMarkdownInBackgroundFrom: (aButton anchor ifNil: [ aButton ]) ]
]

{ #category : #'*Lepiter-Markdown' }
LePage >> markdownExportConfiguration [
	^ AsyncFutureExecutionConfiguration new
		customGroup: #LepiterExport;
		lowPriority;
		yourself
]
