Extension { #name : #Date }

{ #category : #'*Lepiter-Utilities' }
Date >> iso8601 [
	self
		deprecated: 'Use #asIso8601 instead'
		transformWith: '`@receiver iso8601' -> '`@receiver asIso8601'.
	^ self asIso8601
]
