Class {
	#name : #LePageEditHistoryRedoAction,
	#superclass : #LePageEditHistoryAction,
	#category : #'Lepiter-History-Storage'
}

{ #category : #hook }
LePageEditHistoryRedoAction >> applyOn: aPage [
	| redoResult |
	redoResult := self editEvent redoOn: aPage.
	
	self pageHistory 
		addUndoActionForEvent: self editEvent.
		
	^ redoResult
]

{ #category : #accessing }
LePageEditHistoryRedoAction >> eventDescriptionText [
	^ super eventDescriptionText
		foreground: BlTheme default label metadataTextForeground
]

{ #category : #accessing }
LePageEditHistoryRedoAction >> label [
	^ 'Redo'
]

{ #category : #accessing }
LePageEditHistoryRedoAction >> labelText [
	^ super labelText foreground: BlTheme default label metadataTextForeground
]
