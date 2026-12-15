Extension { #name : #GtPhlowViewsBasedToolStep }

{ #category : #'*Lepiter-Playground' }
GtPhlowViewsBasedToolStep >> dragPlaygroundVerticallyBy: aNumber [
	^ (self mouseDragBy: 0 @ aNumber)
		label: ('Drag inspector playground by {1}' format: { aNumber });
		referenceSender;
		// LeInspectorPlaygroundResizerId
]
