Class {
	#name : #LePlainTextCoderSnippetElementWithRustTextEditorStencil,
	#superclass : #LePlainTextSnippetElementStencil,
	#category : #'Lepiter-Snippet-Text-Support'
}

{ #category : #'api - instantiation' }
LePlainTextCoderSnippetElementWithRustTextEditorStencil >> create [
	<return: #BlElement>
	^ self basicElement
		initializeEditorElement: (GtTextEditorElement new
				defaultFont: BlTheme default editor defaultTextFont;
				defaultForeground: BlTheme default editor defaultTextForeground;
				in: [ :anEditor | anEditor privateEditorHandle enableInMemoryCommandsRecorder ];
				yourself)
]
