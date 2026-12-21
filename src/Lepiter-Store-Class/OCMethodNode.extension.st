Extension { #name : #OCMethodNode }

{ #category : #'*Lepiter-Store-Class' }
OCMethodNode >> isLepiterPageStore [
	^ self hasPragmaNamed: #lepiterPageStore
]
