"
Examples for renaming variables in Lepiter Pharo snippets with the Rust text editor.
"
Class {
	#name : #LePharoSnippetRustEditorExamples,
	#superclass : #Object,
	#category : #'Lepiter-Pharo-RustEditor-Examples'
}

{ #category : #examples }
LePharoSnippetRustEditorExamples >> cancelImplicitVariableRenameAcrossLepiterPage [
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
LePharoSnippetRustEditorExamples >> snippetWithUnboundVariableAndShadowedBlockArgument [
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
LePharoSnippetRustEditorExamples >> snippetWithUnboundVariableRename [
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
