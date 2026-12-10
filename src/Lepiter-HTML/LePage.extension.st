Extension { #name : #LePage }

{ #category : #'*Lepiter-HTML' }
LePage >> exportAsHTMLInBackgroundFrom: anElement [
	"Export as a low-priority future, outside the UI process and below GT's own tools, so that the
	UI stays responsive and an export can be stopped from the tools (e.g. the Monitor).
	The promise is registered with aButton: a scripter waits for it, and closing the button's pane
	cancels it. When done, spawn the result from aButton, or the exception if the export failed."

	| aFuture aPromise |
	anElement disable.
	aFuture := [ | aTempDir anOutput |
		aTempDir := GtTemporaryDirectory new.
		anOutput := LeHtmlPageExporter exportPage: self to: aTempDir reference.
		anOutput optionAt: GtTemporaryDirectory put: aTempDir.
		BlTaskAction
			enqueueElement: anElement
			action: [ anElement enable.
				anElement phlow spawnObject: anOutput ].
		anOutput ] asAsyncFuture.
	aFuture := aFuture
			on: Error
			do: [ :anException | 
				BlTaskAction
					enqueueElement: anElement
					action: [ anElement enable.
						anElement phlow spawnObject: (GtPhlowExceptionFreezer freeze: anException) ].
				anException ].
	aPromise := aFuture await: self exportConfiguration.
	anElement enqueueTask: (BlPromiseTask new promise: aPromise).
	anElement
		fireEvent: (BrAsyncElementFutureScheduledEvent new futurePromise: aPromise).
	^ aPromise
]

{ #category : #'*Lepiter-HTML' }
LePage >> gtHTMLLocalExportActionFor: anAction [
	<gtAction>
	self database ifNil: [ ^ anAction noAction ].
	self database isDatabase ifFalse: [ ^ anAction noAction ].

	^ anAction button
		label: 'Export as HTML';
		tooltip: 'Export the page into an HTML format and store locally';
		priority: 10;
		target: LePageActionTarget;
		icon: BrGlamorousVectorIcons save;
		action: [ :aButton | self exportAsHTMLInBackgroundFrom: (aButton anchor ifNil: [ aButton ]) ]
]
