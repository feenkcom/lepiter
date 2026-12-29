Class {
	#name : #LeIcons,
	#superclass : #Object,
	#category : #'Lepiter-UI-Basic - UI'
}

{ #category : #accessing }
LeIcons class >> lepiterDatabase [
	<script: 'self lepiterDatabase inspect'>
	^ [ BlElement new
		size: 16 @ 16;
		addChildren: {BrGlamorousVectorIcons database create.
				self newLepiterGlyphWithPadding: (BlInsets top: 9 bottom: 6)};
		yourself ] asStencil
]

{ #category : #accessing }
LeIcons class >> lepiterIcon [
	<script: 'self lepiterIcon inspect'>
	^ [ self newLepiterGlyphWithPadding: (BlInsets all: 1) ] asStencil
]

{ #category : #accessing }
LeIcons class >> lepiterPage [
	<script: 'self lepiterPage inspect'>
	^ [ | anOutline |
	anOutline := BlElement new.
	anOutline
		size: 16 @ 16;
		outskirts: BlOutskirts centered;
		geometry: (BlSvgPath new
				svg: 'M 15 5.1426 C 15 3.81638 14.8222 3.6523 13.52342 2.3398 L 13.5097 2.32622 C 12.20406 1 12.19048 1 10.85054 1 C 9.06638 1 1 1 1 1 L 1 15 L 15 15 L 15 5.1426 Z M 15 5.07428 C 15 3.81638 14.98628 3.81638 12.19048 3.81638 L 12.19048 3.81638 C 12.19048 1.01372 12.19048 1 10.93258 1'
				viewbox: (0 @ 0 extent: 16 @ 16));
		border: (BlBorder paint: anOutline theme label defaultTextForeground width: 1).
	BlElement new
		size: 16 @ 16;
		addChildren: {anOutline.
				self newLepiterGlyphWithPadding: (BlInsets all: 4)};
		yourself ] asStencil
]

{ #category : #private }
LeIcons class >> newLepiterGlyphWithPadding: anInsets [
	| aGlyph |
	aGlyph := BlTextElement new.
	aGlyph
		defaultTextForeground: aGlyph theme label defaultTextForeground;
		text: ('ĭ' asRopedText
				glamorousRegularFont;
				bold;
				yourself);
		padding: anInsets.
	^ aGlyph asScalableElement size: 16 @ 16
]
