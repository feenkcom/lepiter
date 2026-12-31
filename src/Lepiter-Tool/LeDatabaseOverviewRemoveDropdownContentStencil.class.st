Class {
	#name : #LeDatabaseOverviewRemoveDropdownContentStencil,
	#superclass : #BrStencil,
	#instVars : [
		'anchor',
		'icon',
		'label',
		'action',
		'databaseElement'
	],
	#category : #'Lepiter-Tool-Stencils'
}

{ #category : #'instance creation' }
LeDatabaseOverviewRemoveDropdownContentStencil class >> newButtonFor: aDatabaseElement [
	| removeButton |
	removeButton := BrButton new.
	removeButton
		aptitude: BrGlamorousButtonWithIconAptitude
				+ (BrGlamorousWithExplicitDropdownAptitude
						handle: [ BrButton new
								icon: BrGlamorousVectorIcons empty;
								aptitude: BrGlamorousButtonRectangularAptitude + BrGlamorousButtonIconAptitude ]
						content: (self new
								databaseElement: aDatabaseElement;
								anchor: removeButton));
		id: #'remove-knowledge-base';
		beSmallSize;
		margin: (BlInsets left: 3);
		label: 'Remove knowledge base';
		icon: BrGlamorousVectorIcons remove.
	^ removeButton
]

{ #category : #accessing }
LeDatabaseOverviewRemoveDropdownContentStencil >> action [
	^ action
]

{ #category : #accessing }
LeDatabaseOverviewRemoveDropdownContentStencil >> action: anObject [
	action := anObject
]

{ #category : #accessing }
LeDatabaseOverviewRemoveDropdownContentStencil >> anchor [
	^ anchor
]

{ #category : #accessing }
LeDatabaseOverviewRemoveDropdownContentStencil >> anchor: anObject [
	anchor := anObject
]

{ #category : #'api - instantiation' }
LeDatabaseOverviewRemoveDropdownContentStencil >> create [
	^ BrVerticalPane new
		hFitContent;
		alignCenterLeft;
		vFitContent;
		addChild: self newDescriptionElement;
		addChild: self newConfirmationButton.
]

{ #category : #'private - accessing' }
LeDatabaseOverviewRemoveDropdownContentStencil >> database [
	^ self databaseElement 
		ifNotNil: [ :anElement | anElement database ] 
		ifNil: [ LeDatabase null ]
]

{ #category : #accessing }
LeDatabaseOverviewRemoveDropdownContentStencil >> databaseElement [
	^ databaseElement
]

{ #category : #accessing }
LeDatabaseOverviewRemoveDropdownContentStencil >> databaseElement: anElement [
	databaseElement := anElement
]

{ #category : #'private - accessing' }
LeDatabaseOverviewRemoveDropdownContentStencil >> databaseName [
	^ self databaseElement databaseName
]

{ #category : #'private - actions' }
LeDatabaseOverviewRemoveDropdownContentStencil >> hideDropdown [
	self anchor ifNotNil: [ :theAnchor | 
		theAnchor dispatchEvent: (BrDropdownHideWish new anchor: theAnchor) ]
]

{ #category : #accessing }
LeDatabaseOverviewRemoveDropdownContentStencil >> icon [
	^ icon
]

{ #category : #accessing }
LeDatabaseOverviewRemoveDropdownContentStencil >> icon: anObject [
	icon := anObject
]

{ #category : #initialization }
LeDatabaseOverviewRemoveDropdownContentStencil >> initialize [
	super initialize.
	action := [ :aConfirmationButton | self removeDatabase ].
	icon := BrGlamorousVectorIcons remove.
	label := 'Remove knowledge base'
]

{ #category : #accessing }
LeDatabaseOverviewRemoveDropdownContentStencil >> label [
	^ label
]

{ #category : #accessing }
LeDatabaseOverviewRemoveDropdownContentStencil >> label: anObject [
	label := anObject
]

{ #category : #'private - accessing' }
LeDatabaseOverviewRemoveDropdownContentStencil >> localStoreRootDirectory [
	^ self database isDatabase 
		ifTrue: [ self database localStoreRootDirectory ]
		ifFalse: [ nil ]
]

{ #category : #'private - instance creation' }
LeDatabaseOverviewRemoveDropdownContentStencil >> newConfirmationButton [
	^ BrButton new
		id: #'confirm-remove-knowledge-base';
		icon: self icon;
		beSmallSize;
		requestFocus;
		aptitude: BrGlamorousButtonWithIconAndLabelAptitude new;
		label: self label;
		margin: (BlInsets
				top: 0
				left: 10
				bottom: 10
				right: 0);
		action: [ :theButton | 
			self hideDropdown.
			self action cull: theButton ]
]

{ #category : #'private - instance creation' }
LeDatabaseOverviewRemoveDropdownContentStencil >> newDescriptionElement [
	^ self localStoreRootDirectory
		ifNil: [ self newNoStorageDescriptionElement ]
		ifNotNil: [ self newStorageDescriptionElement ]
]

{ #category : #'private - instance creation' }
LeDatabaseOverviewRemoveDropdownContentStencil >> newNoStorageDescriptionElement [
	| aDescription aFile |
	aDescription := 'Remove database <1s>?' expandMacrosWith: self databaseName.
	aFile := self localStoreRootDirectory.
	^ BrLabel new
		margin: (BlInsets all: 10);
		aptitude: BrGlamorousLabelAptitude new glamorousRegularFont;
		text: aDescription
]

{ #category : #'private - instance creation' }
LeDatabaseOverviewRemoveDropdownContentStencil >> newStorageDescriptionElement [
	| aQuestion aPageCount anExplanation |
	aQuestion := 'Remove <1s> from your knowledge bases?'
			expandMacrosWith: self databaseName.
	aPageCount := self database pageCount.
	anExplanation := aPageCount isZero
			ifTrue: [ 'The database is empty.' ]
			ifFalse: [ 'The database has <1s> <2s>.'
					expandMacrosWith: aPageCount asString
					with: ('page' asPluralBasedOn: aPageCount) ].
	^ BrVerticalPane new
		fitContent;
		margin: (BlInsets all: 10);
		addChild: (BrLabel new
				margin: (BlInsets bottom: 3);
				aptitude: BrGlamorousLabelAptitude new glamorousRegularFont;
				text: aQuestion);
		addChild: (BrLabel new
				aptitude: (BrGlamorousLabelAptitude new
						glamorousRegularFont;
						foreground: BlTheme default label metadataTextForeground);
				text: anExplanation , ' Files will stay on disk.')
]

{ #category : #'private - actions' }
LeDatabaseOverviewRemoveDropdownContentStencil >> removeDatabase [
	self databaseElement ifNotNil: [ :anElement | anElement removeDatabase ]
]
