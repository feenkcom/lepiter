"
I show which view the Comment tab of a package coder is, {{gtMethod:Package>>#gtPackageCommentViewFor:context:}}: the Lepiter comment of the package's manifest class ({{gtMethod:Behavior>>#gtCoderLepiterCommentsFor:}}) when the manifest has a comment, the plain text editor of the package comment otherwise; and that Save in the Lepiter comment writes the manifest's comment.
"
Class {
	#name : #GtPackageCommentViewExamples,
	#superclass : #Object,
	#category : #'Lepiter-Pharo-Examples'
}

{ #category : #accessing }
GtPackageCommentViewExamples >> commentViewOf: aPackage [
	| aContext |
	aContext := GtPhlowContext new.
	aContext packageCoder: (GtPharoPackageCoder forPackage: aPackage).
	^ aPackage gtPackageCommentViewFor: GtPhlowView empty context: aContext
]

{ #category : #examples }
GtPackageCommentViewExamples >> manifestCommentIsSavedFromThePackageCoder [
	"An edit of the Comment tab of a package coder, saved with the tab's Save button, becomes the comment of the package's manifest. The tab forwards to the manifest's Lepiter comment, whose Save action must not need the tab's element."

	<gtExample>
	<return: #ByteString>
	^ GtRefactoryChangeManager
		isolatedInstanceDuring: [ :aChangeManager | 
			| aManifest aScripter aTab aCommentElement aSaveButton aComment |
			aManifest := (PackageManifest
					<< #ManifestGtPackageCommentViewExamplesTemporary)
					package: 'GtPackageCommentViewExamples-Temporary';
					install.
			[ aManifest comment: 'The first comment'.
			aScripter := BlScripter new
					extent: 900 @ 600;
					element: (GtCoderElement forPackage: aManifest package);
					yourself.
			aScripter pulseUntilReady.
			aTab := aScripter element
					allChildrenBreadthFirstDetect: [ :each | (each isKindOf: BlTextElement) and: [ each text asString = 'Comment' ] ]
					ifFound: [ :each | each ]
					ifNone: [ nil ].
			self assert: aTab notNil.
			BlSpace simulateClickOn: aTab.
			aScripter pulseUntilReady.
			aCommentElement := aScripter element
					allChildrenBreadthFirstDetect: [ :each | each isKindOf: LeCoderCommentElement ]
					ifFound: [ :each | each ]
					ifNone: [ nil ].
			self assert: aCommentElement notNil.
			aCommentElement page children first updateString: 'The saved comment'.
			aSaveButton := aScripter element
					allChildrenBreadthFirstDetect: [ :each | 
						(each isKindOf: BrButton)
							and: [ ([ each phlow entity ] on: Error do: [ :anError | nil ])
									ifNil: [ false ]
									ifNotNil: [ :anAction | 
										(anAction isKindOf: GtPhlowButtonAction)
											and: [ anAction definingMethod notNil
													and: [ anAction definingMethod selector = #gtCoderLepiterCommentsFor: ] ] ] ] ]
					ifFound: [ :each | each ]
					ifNone: [ nil ].
			self assert: aSaveButton notNil.
			BlSpace simulateClickOn: aSaveButton.
			aScripter pulseUntilReady.
			aComment := aManifest comment.
			self assert: aComment equals: 'The saved comment'.
			aComment ] ensure: [ aManifest package removeFromSystem ] ]
]

{ #category : #examples }
GtPackageCommentViewExamples >> manifestCommentIsShownAsTheManifestsLepiterComment [
	<gtExample>
	<return: #GtPhlowForwarderView>
	| aPackage aView |
	aPackage := 'Bloc' asPackage.
	self assert: aPackage packageManifestOrNil hasComment.
	aView := self commentViewOf: aPackage.
	self assert: (aView isKindOf: GtPhlowForwarderView).
	self assert: aView title asString equals: 'Comment'.
	self assert: aView object value equals: aPackage packageManifestOrNil.
	self assert: aView viewSymbol equals: #gtCoderLepiterCommentsFor:.
	^ aView
]

{ #category : #examples }
GtPackageCommentViewExamples >> manifestWithoutCommentKeepsTheTextEditor [
	<gtExample>
	<return: #GtPhlowTextEditorView>
	| aPackage aView |
	aPackage := 'GToolkit-Pager' asPackage.
	self assert: aPackage packageManifestOrNil notNil.
	self assert: aPackage packageManifestOrNil hasComment not.
	aView := self commentViewOf: aPackage.
	self assert: (aView isKindOf: GtPhlowTextEditorView).
	^ aView
]

{ #category : #examples }
GtPackageCommentViewExamples >> packageWithoutManifestKeepsTheTextEditor [
	<gtExample>
	<return: #GtPhlowTextEditorView>
	| aPackage aView |
	aPackage := 'GToolkit-Coder-Extensions' asPackage.
	self assert: aPackage packageManifestOrNil isNil.
	aView := self commentViewOf: aPackage.
	self assert: (aView isKindOf: GtPhlowTextEditorView).
	^ aView
]

{ #category : #examples }
GtPackageCommentViewExamples >> withoutAPackageCoderThereIsNoCommentView [
	<gtExample>
	<return: #GtPhlowEmptyView>
	| aView |
	aView := 'Bloc' asPackage
			gtPackageCommentViewFor: GtPhlowView empty
			context: GtPhlowContext new.
	self assert: (aView isKindOf: GtPhlowEmptyView).
	^ aView
]
