Class {
	#name : #LeRangedFileLinkResolver,
	#superclass : #Object,
	#classInstVars : [
		'parser'
	],
	#category : #'Lepiter-UI-Snippet-Text styler'
}

{ #category : #resolving }
LeRangedFileLinkResolver class >> fileReferenceFor: aUrlString resolveUrl: aBlock [
	| parsed lines fileUrl file |
	parsed := self parser parse: aUrlString onError: [ ^ nil ].
	lines := parsed value.
	(lines isEmpty or: [ lines first < 1 ]) ifTrue: [ ^ nil ].
	(aBlock value: aUrlString) isValid ifTrue: [ ^ nil ].
	fileUrl := aBlock value: parsed key.
	fileUrl isFile ifFalse: [ ^ nil ].
	file := fileUrl asFileReference.
	file isFile ifFalse: [ ^ nil ].	"Use the next line boundary to include the full last line."
	^ file asGtFileReferenceWithRanges
		addStartLine: lines first
			startColumn: 1
			endLine: lines last + 1
			endColumn: 0;
		yourself
]

{ #category : #accessing }
LeRangedFileLinkResolver class >> parser [
	^ parser
		ifNil: [ | lineNumber singleLine lineRange suffix path |
			lineNumber := #digit asPParser plus flatten.
			singleLine := lineNumber
					==> [ :line | 
						{line.
							line} ].
			lineRange := lineNumber , $- asPParser , lineNumber
					map: [ :first :_separator :last | 
						{first.
							last} ].
			suffix := ($: asPParser , (lineRange / singleLine)) end ==> #second.
			path := suffix negate plus flatten.
			parser := (path , suffix
					map: [ :filePath :lines | filePath -> (lines first asNumber to: lines last asNumber) ])
					optimize ]
]
