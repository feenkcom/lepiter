Class {
	#name : #LeDatabaseOverviewAddItemViewModel,
	#superclass : #LeContentViewModel,
	#category : #'Lepiter-Tool-Support'
}

{ #category : #converting }
LeDatabaseOverviewAddItemViewModel >> asHomeDatabaseElement [
	^ LeDatabaseOverviewAddCard new
		contentUIModel: self;
		exact: 300 @ 400;
		margin: (BlInsets
				top: 10
				left: 20
				bottom: 20
				right: 20);
		yourself
]
