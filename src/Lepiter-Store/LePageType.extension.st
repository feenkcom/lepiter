Extension { #name : #LePageType }

{ #category : #'*Lepiter-Store' }
LePageType class >> leJsonV3Name [

	^ #pageType
]

{ #category : #'*Lepiter-Store' }
LePageType class >> leJsonV4Name [

	^ #pageType
]

{ #category : #'*Lepiter-Store' }
LePageType class >> updatePageTypes [
	"Send from the class-side initialize method of a new page type.
    Existing databases may predate the new type, as may the cached
    JSON reader and writer mappings."

    LeDatabase allSubInstancesDo: #populatePageTypes.
    LeJsonV4 cleanUp
]
