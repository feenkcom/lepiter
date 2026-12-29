Class {
	#name : #LeLocalSyncConcreteDatabaseMonitorStatus,
	#superclass : #LeLocalSyncStatus,
	#category : #'Lepiter-Tool-Monitoring'
}

{ #category : #accessing }
LeLocalSyncConcreteDatabaseMonitorStatus >> databaseName [
	^ self database databaseName
]

{ #category : #'gt-extensions' }
LeLocalSyncConcreteDatabaseMonitorStatus >> newStatusBadge [
	| badge color |
	badge := BrLabel new.
	color := self isErrorStatus
			ifTrue: [ badge theme status errorBackgroundColor ]
			ifFalse: [ self hasPendingChanges
					ifTrue: [ badge theme status failureBackgroundColor ]
					ifFalse: [ badge theme status successBackgroundColor ] ].
	^ badge
		id: #'local-sync-status';
		aptitude: (BrGlamorousLabelAptitude new glamorousRegularFont fontSize: 11);
		geometry: (BlRoundedRectangleGeometry cornerRadius: 4);
		padding: (BlInsets
				top: 1
				left: 6
				bottom: 1
				right: 6);
		fitContent;
		background: color;
		border: (BlBorder paint: color width: 1);
		text: self shortName;
		yourself
]

{ #category : #'gt-extensions' }
LeLocalSyncConcreteDatabaseMonitorStatus >> statusWidget [
	^ BrHorizontalPane new
		fitContent;
		alignCenter;
		addChild: self newStatusBadge;
		yourself
]
