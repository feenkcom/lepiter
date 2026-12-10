Extension { #name : #LePage }

{ #category : #'*Lepiter-Export' }
LePage >> exportConfiguration [
	^ AsyncFutureExecutionConfiguration new
		customGroup: #LepiterExport;
		lowPriority;
		yourself
]
