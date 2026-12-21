Class {
	#name : #LePageStorePredicateExamples,
	#superclass : #Object,
	#category : #'Lepiter-Store-Class-Examples'
}

{ #category : #examples }
LePageStorePredicateExamples >> compiledMethods [
	<gtExample>
	| methods |
	methods := self methodSources
			collect: [ :source | 
				OpalCompiler new
					source: source;
					compile ].
	self
		assert: (methods collect: [ :method | method isLepiterPageStore ])
		equals: #(true false false).
	^ methods
]

{ #category : #examples }
LePageStorePredicateExamples >> methodNodes [
	<gtExample>
	| nodes |
	nodes := self methodSources
			collect: [ :source | 
				OpalCompiler new
					source: source;
					parse ].
	self
		assert: (nodes collect: [ :node | node isLepiterPageStore ])
		equals: #(true false false).
	^ nodes
]

{ #category : #accessing }
LePageStorePredicateExamples >> methodSources [
	^ #('page <lepiterPageStore> ^ 1' 'plain ^ 1' 'links <lepiterExplicitLinksStore> ^ 1')
]

{ #category : #examples }
LePageStorePredicateExamples >> rbMethods [
	<gtExample>
	| methods |
	methods := self methodSources
			collect: [ :source | 
				RBMethod
					for: nil
					source: source
					selector: (OpalCompiler new
							source: source;
							parse) selector ].
	self
		assert: (methods collect: [ :method | method isLepiterPageStore ])
		equals: #(true false false).
	^ methods
]

{ #category : #examples }
LePageStorePredicateExamples >> rbMethodsWithCompiledMethods [
	<gtExample>
	| methods |
	methods := self compiledMethods
			collect: [ :method | 
				RBMethod
					for: nil
					fromMethod: method
					andSelector: method selector ].
	self
		assert: (methods collect: [ :method | method isLepiterPageStore ])
		equals: #(true false false).
	^ methods
]
