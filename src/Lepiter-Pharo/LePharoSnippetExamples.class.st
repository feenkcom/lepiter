Class {
	#name : #LePharoSnippetExamples,
	#superclass : #Object,
	#category : #'Lepiter-Pharo-Examples'
}

{ #category : #examples }
LePharoSnippetExamples >> cancelImplicitVariableRenameAcrossLepiterPage [
	<gtExample>
	<return: #LePage>
	| aPage aSnippet aCoder aViewModel aNode anEditor aController |
	aPage := LePage named: 'Cancel implicit variable rename across snippets'.
	aPage addSnippet: (LePharoSnippet code: 'test := 1').
	aSnippet := aPage addSnippet: (LePharoSnippet code: 'test + 2').
	aPage addSnippet: (LePharoSnippet code: 'test + 4').
	aCoder := aSnippet coder.
	aViewModel := aCoder asCoderViewModel.
	aCoder astSync
		allNodesDo: [ :each | (each isVariable and: [ each source = 'test' ]) ifTrue: [ aNode := each ] ].
	anEditor := GtTextEditorElement new.
	anEditor text: aSnippet code asRopedText.
	aController := GtPharoRenameTemporaryCoderController new
			originalNode: aNode;
			documentId: nil;
			editorElement: anEditor;
			sourceCoderViewModel: aViewModel;
			install.
	aController variableModel updateCurrentName: 'renamedTest' source: self.
	aController variableModel requestCancelSource: self.
	self
		assert: (aPage children collect: #code) asArray
		equals: #('test := 1' 'test + 2' 'test + 4').
	^ aPage
]

{ #category : #examples }
LePharoSnippetExamples >> database [
	<gtExample>
	<return: #LeDatabase>
	| database |
	database := LeDatabase new.
	database userEmail: self userEmail.

	self assert: database size equals: 0.

	^ database
]

{ #category : #examples }
LePharoSnippetExamples >> pageWithCodeAndTextSnippets [
	<gtExample>
	<return: #LePage>
	| database page snippet |
	database := self database.
	page := database pageBuilder
			title: 'Page 1';
			add.
	page addSnippet: (LePharoSnippet code: '1.').
	page addSnippet: (LeTextSnippet string: '2').
	page addSnippet: (LePharoSnippet code: '3.').
	page addSnippet: (LeTextSnippet string: '4').
	snippet := page children at: 1.
	self assert: snippet editEmail equals: self userEmail.
	self assert: snippet createEmail equals: self userEmail.
	self assert: page childrenCount equals: 4.
	^ page
]

{ #category : #examples }
LePharoSnippetExamples >> pageWithPharoSnippets [
	<gtExample>
	<return: #LePage>
	| database page snippet |
	database := self database.
	page := database pageBuilder
			title: 'Page 1';
			add.
	page addSnippet: (LePharoSnippet code: '1.').
	page addSnippet: (LePharoSnippet code: '2.').
	page addSnippet: (LePharoSnippet code: '3.').
	page addSnippet: (LePharoSnippet code: '4.').
	snippet := page children at: 1.
	self assert: snippet editEmail equals: self userEmail.
	self assert: snippet createEmail equals: self userEmail.
	self assert: page childrenCount equals: 4.
	^ page
]

{ #category : #examples }
LePharoSnippetExamples >> renameImplicitVariableAcrossLepiterPage [
	<gtExample>
	<return: #LePage>
	| aPage aSnippet aCoder aViewModel aNode anEditor aController |
	aPage := LePage named: 'Rename implicit variable across snippets'.
	aPage addSnippet: (LePharoSnippet code: 'test := 1').
	aSnippet := aPage addSnippet: (LePharoSnippet code: 'test + 2').
	aPage addSnippet: (LePharoSnippet code: 'test + 4').
	aCoder := aSnippet coder.
	aViewModel := aCoder asCoderViewModel.
	aCoder astSync
		allNodesDo: [ :each | (each isVariable and: [ each source = 'test' ]) ifTrue: [ aNode := each ] ].
	self assert: aNode whoDefines isNil.
	anEditor := GtTextEditorElement new.
	anEditor text: aSnippet code asRopedText.
	aController := GtPharoRenameTemporaryCoderController new
			originalNode: aNode;
			documentId: nil;
			editorElement: anEditor;
			sourceCoderViewModel: aViewModel;
			install.
	aController variableModel updateCurrentName: 'renamedTest' source: self.
	aController variableModel requestRefactoringsPreviewSource: self.
	self
		assert: (aPage children collect: #code) asArray
		equals: #('renamedTest := 1' 'renamedTest + 2' 'renamedTest + 4').
	^ aPage
]

{ #category : #examples }
LePharoSnippetExamples >> snippetWithUnboundVariableAndShadowedBlockArgument [
	<gtExample>
	<return: #GtPharoRenameTemporaryCoderController>
	| aSource aCoder aViewModel aNode anEditor aController |
	aSource := 'type + ([ :type | type ] value) + type'.
	aCoder := GtPharoSnippetCoder forSource: aSource.
	aViewModel := aCoder asCoderViewModel.
	aCoder astSync
		allNodesDo: [ :each | 
			(aNode isNil and: [ each isVariable and: [ each source = 'type' ] ])
				ifTrue: [ aNode := each ] ].
	self assert: aNode whoDefines isNil.
	anEditor := GtTextEditorElement new.
	anEditor text: aSource asRopedText.
	aController := GtPharoRenameTemporaryCoderController new
			originalNode: aNode;
			documentId: nil;
			editorElement: anEditor;
			sourceCoderViewModel: aViewModel;
			install.
	self assert: aController variableModel originalIntervals size equals: 2.
	aController variableModel updateCurrentName: 'renamedType' source: self.
	aController variableModel requestRefactoringsPreviewSource: self.
	self
		assert: aViewModel sourceText asString
		equals: 'renamedType + ([ :type | type ] value) + renamedType'.
	^ aController
]

{ #category : #examples }
LePharoSnippetExamples >> snippetWithUnboundVariableRename [
	<gtExample>
	<return: #GtPharoRenameTemporaryCoderController>
	| aSource aCoder aViewModel aNode anEditor aController |
	aSource := 'type + 2'.
	aCoder := GtPharoSnippetCoder forSource: aSource.
	aViewModel := aCoder asCoderViewModel.
	aCoder astSync
		allNodesDo: [ :each | (each isVariable and: [ each source = 'type' ]) ifTrue: [ aNode := each ] ].
	self assert: aNode whoDefines isNil.
	anEditor := GtTextEditorElement new.
	anEditor text: aSource asRopedText.
	aController := GtPharoRenameTemporaryCoderController new
			originalNode: aNode;
			documentId: nil;
			editorElement: anEditor;
			sourceCoderViewModel: aViewModel;
			install.
	self assert: aController variableModel originalIntervals size equals: 1.
	aController variableModel updateCurrentName: 'renamedType' source: self.
	aController variableModel requestRefactoringsPreviewSource: self.
	self assert: aViewModel sourceText asString equals: 'renamedType + 2'.
	^ aController
]

{ #category : #private }
LePharoSnippetExamples >> userEmail [

	^ LeEmail address: 'snippets@email.com'
]
