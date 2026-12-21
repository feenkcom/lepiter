Extension { #name : #RBMethod }

{ #category : #'*Lepiter-Store-Class' }
RBMethod >> isLepiterPageStore [
	^ self compiledMethod
		ifNil: [ self ast isLepiterPageStore ]
		ifNotNil: [ :aCompiledMethod | aCompiledMethod isLepiterPageStore ]
]
