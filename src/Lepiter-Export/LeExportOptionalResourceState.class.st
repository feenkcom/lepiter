"
A discovered preview that no renderer has requested. It is neither assembled nor saved, even if a cached output exists.
"
Class {
	#name : #LeExportOptionalResourceState,
	#superclass : #LeExportUninitializedResourceState,
	#category : #'Lepiter-Export-Resources - State'
}

{ #category : #accessing }
LeExportOptionalResourceState >> color [
	^ BlTheme default label metadataTextForeground
]

{ #category : #accessing }
LeExportOptionalResourceState >> name [
	^ 'optional'
]
