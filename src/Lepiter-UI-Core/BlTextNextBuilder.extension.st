Extension { #name : #BlTextNextBuilder }

{ #category : #'*Lepiter-UI-Core' }
BlTextNextBuilder >> showException: anException [
	| stack |
	
	stack := anException signalerContext stack.

	self 
		expandingAdornment: [ 
			| button list card |
			button := anException asDebuggableElement vFitContent.
			list := (GtPhlowView empty list items: stack) asElementDo: #yourself.
			card := list asVerticallyResizableDo: [ :aContainer |
				aContainer addChild: button at: 1.
				aContainer layout: BlLinearLayout vertical.
				aContainer padding: (BlInsets all: 10).
				aContainer constraintsDo: [ :c |
					c horizontal matchParent.
					c vertical exact: 200 ] ].
			card addAptitude: GtPreviewAptitude new.
			card ];
		print: anException
]
