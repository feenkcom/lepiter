Class {
	#name : #LePageValidatorMissingReferencesResult,
	#superclass : #Object,
	#instVars : [
		'targetPage',
		'snippetsWithMissingReferences',
		'classAnnotations',
		'methodAnnotations',
		'exampleAnnotations',
		'packageAnnotations',
		'pragmaAnnotations'
	],
	#category : #'Lepiter-Validator-Model'
}

{ #category : #adding }
LePageValidatorMissingReferencesResult >> addMissingClassAnnotation: aClassAnnotation [
	classAnnotations add: aClassAnnotation
]

{ #category : #adding }
LePageValidatorMissingReferencesResult >> addMissingExampleAnnotation: anExampleAnnotation [
	exampleAnnotations add: anExampleAnnotation
]

{ #category : #adding }
LePageValidatorMissingReferencesResult >> addMissingMethodAnnotation: aClassAnnotation [
	methodAnnotations add: aClassAnnotation
]

{ #category : #adding }
LePageValidatorMissingReferencesResult >> addMissingPackageAnnotation: aPackageAnnotation [
	packageAnnotations add: aPackageAnnotation
]

{ #category : #adding }
LePageValidatorMissingReferencesResult >> addMissingPragmaAnnotation: aPragmaAnnotation [
	pragmaAnnotations add: aPragmaAnnotation
]

{ #category : #adding }
LePageValidatorMissingReferencesResult >> addSnippetWithMissingReference: aSnippet [
	snippetsWithMissingReferences add: aSnippet
]

{ #category : #accessing }
LePageValidatorMissingReferencesResult >> asPageValidatorPhlowTool [
	<return: #GtPhlowTool>
	^ self targetPage asPageValidatorPhlowTool
]

{ #category : #accessing }
LePageValidatorMissingReferencesResult >> classAnnotations [
	^ classAnnotations 
]

{ #category : #accessing }
LePageValidatorMissingReferencesResult >> exampleAnnotations [
	^ exampleAnnotations
]

{ #category : #printing }
LePageValidatorMissingReferencesResult >> gtDisplayOn: aStream [
	super gtDisplayOn: aStream.
	targetPage ifNotNil: [ 
		aStream nextPut: $(.
		targetPage gtDisplayOn: aStream.
		aStream nextPut: $) ]
]

{ #category : #accessing }
LePageValidatorMissingReferencesResult >> gtLiveFor: aView [ 
	<gtView>
	^ aView forward
		title: 'Page';
		object: [ targetPage ];
		view: #gtLiveFor:
]

{ #category : #ui }
LePageValidatorMissingReferencesResult >> gtViewMissingClassesListFor: aView [
	<gtView>
	^ aView list
		  title: 'Class annotations';
		  priority: 16;
		  items: [ classAnnotations ];
		  itemText: [ :aClassAnnotation | 
			  aClassAnnotation referencedClassName ]
]

{ #category : #ui }
LePageValidatorMissingReferencesResult >> gtViewMissingExamplesListFor: aView [

	<gtView>
	^ aView list
		  title: 'Example annotations';
		  priority: 14;
		  items: [ exampleAnnotations ];
		  itemText: [ :anExampleAnnotation | 
			  anExampleAnnotation referencedExample gtDisplayString ];
		  send: [ :anExampleAnnotation | 
			  anExampleAnnotation referencedExample ]
]

{ #category : #ui }
LePageValidatorMissingReferencesResult >> gtViewMissingMethodsListFor: aView [
	<gtView>
	^ aView list
		  title: 'Methods';
		  priority: 12;
		  items: [ methodAnnotations ];
		  itemText: [ :aMethodAnnotation | 
			  aMethodAnnotation nameNode className, '>>',aMethodAnnotation nameNode methodName ]
]

{ #category : #ui }
LePageValidatorMissingReferencesResult >> gtViewMissingPackagesListFor: aView [
	<gtView>
	^ aView list
		title: 'Package annotations';
		priority: 17;
		items: [ packageAnnotations ];
		itemText: [ :aPackageAnnotation | 
			aPackageAnnotation nameNode
				ifNil: [ aPackageAnnotation source ]
				ifNotNil: [ aPackageAnnotation packageAndTagName ] ]
]

{ #category : #ui }
LePageValidatorMissingReferencesResult >> gtViewMissingPragmasListFor: aView [
	<gtView>
	^ aView list
		title: 'Pragma annotations';
		priority: 18;
		items: [ pragmaAnnotations ];
		itemText: [ :aPragmaAnnotation | aPragmaAnnotation pragmaName ]
]

{ #category : #ui }
LePageValidatorMissingReferencesResult >> gtViewMissingReferencesInSnippetsFor: aView [

	<gtView>
	^ aView columnedList
		title: 'Snippets';
		priority: 30;
		items: [ snippetsWithMissingReferences ];
		column: 'Type' text: [ :aSnippet | aSnippet class ] width: 200;
		column: 'Content'
			text: [ :aSnippet | aSnippet contentAsString truncateTo: 200 ]
			width: 200
]

{ #category : #ui }
LePageValidatorMissingReferencesResult >> gtViewOverviewFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Overview';
		priority: 5;
		items: [ {'Method Annotations' -> methodAnnotations.
				'Example Annotations' -> exampleAnnotations.
				'Class Annotations' -> classAnnotations.
				'Package Annotations' -> packageAnnotations.
				'Pragma Annotations' -> pragmaAnnotations.
				'Other Snippets' -> snippetsWithMissingReferences} ];
		column: 'Reference type' text: [ :assoc | assoc key ];
		column: 'Number of missing code references'
			text: [ :assoc | assoc value size ];
		send: [ :assoc | assoc value ]
]

{ #category : #initialization }
LePageValidatorMissingReferencesResult >> initialize [
	super initialize.
	classAnnotations := OrderedCollection new.
	methodAnnotations := OrderedCollection new.
	exampleAnnotations := OrderedCollection new.
	packageAnnotations := OrderedCollection new.
	pragmaAnnotations := OrderedCollection new.
	snippetsWithMissingReferences := OrderedCollection new
]

{ #category : #testing }
LePageValidatorMissingReferencesResult >> isNotEmpty [
	^ {classAnnotations.
		methodAnnotations.
		exampleAnnotations.
		packageAnnotations.
		pragmaAnnotations.
		snippetsWithMissingReferences} anySatisfy: [ :each | each notEmpty ]
]

{ #category : #accessing }
LePageValidatorMissingReferencesResult >> methodAnnotations [
	^ methodAnnotations 
]

{ #category : #accessing }
LePageValidatorMissingReferencesResult >> packageAnnotations [
	^ packageAnnotations
]

{ #category : #accessing }
LePageValidatorMissingReferencesResult >> pragmaAnnotations [
	^ pragmaAnnotations
]

{ #category : #accessing }
LePageValidatorMissingReferencesResult >> targetPage [
	^ targetPage
]

{ #category : #accessing }
LePageValidatorMissingReferencesResult >> targetPage: aPage [
	targetPage := aPage
]
