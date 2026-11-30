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
				defaultFont: BlTheme default editor defaultCodeFont;
				defaultForeground: Color black;
				in: [ :anEditor | anEditor privateEditorHandle enableInMemoryCommandsRecorder ];
				yourself)
]
