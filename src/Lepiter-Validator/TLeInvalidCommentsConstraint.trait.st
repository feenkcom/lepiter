Trait {
	#name : #TLeInvalidCommentsConstraint,
	#category : #'Lepiter-Validator-Model'
}

{ #category : #accessing }
TLeInvalidCommentsConstraint >> classCommentPagesDo: aBlock [
	"Evaluate aBlock with a page that holds the comment of each commented class of the packages to analyse"

	self packagesToAnalyse
		do: [ :aPackage | 
			(aPackage definedClasses select: #hasComment)
				do: [ :aClass | aBlock value: (self pageForClassCommentOf: aClass) ] ]
]

{ #category : #accessing }
TLeInvalidCommentsConstraint >> packagesToAnalyse [
	self explicitRequirement
]

{ #category : #accessing }
TLeInvalidCommentsConstraint >> pageForClassCommentOf: aClass [
	| classComment |
	classComment := aClass comment.
		
	^ (LePage pharoCommentClassName: aClass name)
		addSnippet: (LeTextSnippet string: classComment);
		yourself
]
