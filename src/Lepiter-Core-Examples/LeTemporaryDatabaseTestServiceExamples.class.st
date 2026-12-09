Class {
	#name : #LeTemporaryDatabaseTestServiceExamples,
	#superclass : #Object,
	#category : #'Lepiter-Core-Examples-Support'
}

{ #category : #examples }
LeTemporaryDatabaseTestServiceExamples >> defaultEnvironmentKeepsDatabase [
	<gtExample>
	| aTemporaryDatabase aDatabase aReference |
	DefaultExecutionEnvironment
		beActiveDuring: [ aTemporaryDatabase := LeTemporaryDatabase new.
			aDatabase := aTemporaryDatabase database.
			aReference := aTemporaryDatabase reference ].
	self assert: aDatabase monitor isRunning.
	self assert: aReference exists.
	aTemporaryDatabase finalize.
	self assert: aDatabase monitor isRunning not.
	^ aTemporaryDatabase
]

{ #category : #examples }
LeTemporaryDatabaseTestServiceExamples >> managedRunStopsDatabaseAndRemovesDirectory [
	<gtExample>
	| aTestEnvironment aTemporaryDatabase aDatabase aReference aService |
	aTestEnvironment := TestExecutionEnvironment new.
	DefaultExecutionEnvironment
		beActiveDuring: [ aTestEnvironment
				beActiveDuring: [ aService := aTestEnvironment findService: LeTemporaryDatabaseTestService.
					aTemporaryDatabase := LeTemporaryDatabase new.
					aDatabase := aTemporaryDatabase database.
					aReference := aTemporaryDatabase reference.
					self assert: aService isEnabled.
					self assert: (aService databases includes: aTemporaryDatabase).
					self assert: aDatabase monitor isRunning.
					self assert: aReference exists.
					aTestEnvironment cleanUpAfterTest ] ].
	self assert: aDatabase monitor isRunning not.
	self assert: aReference exists not.
	self assert: aService databases isEmpty.
	^ aTemporaryDatabase
]

{ #category : #examples }
LeTemporaryDatabaseTestServiceExamples >> unmanagedRunKeepsDatabase [
	<gtExample>
	| aTestEnvironment aTemporaryDatabase aDatabase aReference aService |
	aTestEnvironment := TestExecutionEnvironment new.
	DefaultExecutionEnvironment
		beActiveDuring: [ aTestEnvironment
				beActiveDuring: [ aTestEnvironment disableServicesForUnmanagedExampleRun.
					aService := aTestEnvironment findService: LeTemporaryDatabaseTestService.
					aTemporaryDatabase := LeTemporaryDatabase new.
					aDatabase := aTemporaryDatabase database.
					aReference := aTemporaryDatabase reference.
					self assert: aService isEnabled not.
					self assert: aService databases isEmpty.
					aTestEnvironment cleanUpAfterTest ] ].
	self assert: aDatabase monitor isRunning.
	self assert: aReference exists.
	aTemporaryDatabase finalize.
	self assert: aDatabase monitor isRunning not.
	^ aTemporaryDatabase
]
