"
I stop {{gtClass:LeTemporaryDatabase}} instances created during managed test and example runs. {{gtMethod:LeTemporaryDatabaseTestService>>#cleanUpAfterTest}} finalizes registered databases. Unmanaged runs leave them available for exploration. See {{gtClass:LeTemporaryDatabaseTestServiceExamples}}.
"
Class {
	#name : #LeTemporaryDatabaseTestService,
	#superclass : #TestExecutionService,
	#instVars : [
		'databases',
		'mutex'
	],
	#category : #'Lepiter-Core-Examples-Support'
}

{ #category : #running }
LeTemporaryDatabaseTestService >> cleanUpAfterTest [
	| someDatabases |
	super cleanUpAfterTest.
	someDatabases := mutex
			critical: [ | aCollection |
				aCollection := databases.
				databases := OrderedCollection new.
				aCollection ].
	someDatabases do: [ :each | each finalize ]
]

{ #category : #accessing }
LeTemporaryDatabaseTestService >> databases [
	^ mutex critical: [ databases copy ]
]

{ #category : #initialization }
LeTemporaryDatabaseTestService >> initialize [
	super initialize.
	mutex := Mutex new.
	databases := OrderedCollection new
]

{ #category : #registering }
LeTemporaryDatabaseTestService >> register: aTemporaryDatabase [
	self isEnabled ifFalse: [ ^ self ].
	mutex critical: [ databases add: aTemporaryDatabase ]
]
