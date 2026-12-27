Extension { #name : #Behavior }

{ #category : #'*Lepiter-Extensions' }
Behavior >> gtCoderLepiterCommentsFor: aView [
	<gtClassView>
	^ aView explicit
		title: 'Comment';
		tooltip: 'Lepiter Class comment';
		priority: 30;
		disableAsync;
		stencil: [ LeCoderCommentElement coderElementFor: self name ];
		actionButtonIcon: BrGlamorousVectorIcons accept
			tooltip: 'Save document'
			action: [ LePharoClassDatabase uniqueInstance savePageNamed: self name ];
		actionUpdateButtonTooltip: 'Update class comment'
]
