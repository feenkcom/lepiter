"
# Expandable snippet container look
Adds support of an optional snippet toolbar which appears below the snippet content when it gets focus.
The snippet toolbar is taken into account when calculating the height of a snippet, which means that even if the toolbar is not visible it still occupies an empty space, which may introduce a visual gap between snippets.

"
Class {
	#name : #LeSnippetExpandableAptitude,
	#superclass : #LeSnippetWithToolbarAptitude,
	#instVars : [
		'shadowAptitude'
	],
	#category : #'Lepiter-UI-Snippet-Looks'
}

{ #category : #private }
LeSnippetExpandableAptitude >> showShadowWithColor: aColor [
	| aTheme |
	aTheme := snippetContainer theme.
	shadowAptitude ifNil: [ shadowAptitude := BrShadowAptitude new ].
	shadowAptitude color: (aColor blocResolveColorForTheme: aTheme).
	snippetContainer
		addAptitude: shadowAptitude;
		background: aTheme default contentBackground
]

{ #category : #private }
LeSnippetExpandableAptitude >> visuallyFocus [
	super visuallyFocus.
	self showShadowWithColor: snippetContainer theme default primaryShadowColor
]

{ #category : #private }
LeSnippetExpandableAptitude >> visuallyHover [
	super visuallyHover.
	self showShadowWithColor: snippetContainer theme default defaultShadowColor
]

{ #category : #private }
LeSnippetExpandableAptitude >> visuallyUnfocusAndUnhover [
	super visuallyUnfocusAndUnhover.
	shadowAptitude ifNotNil: [ snippetContainer removeAptitude: shadowAptitude ].
	snippetContainer background: Color transparent
]
