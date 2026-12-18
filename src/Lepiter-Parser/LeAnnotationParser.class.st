Class {
	#name : #LeAnnotationParser,
	#superclass : #SmaCCGLRParser,
	#category : #'Lepiter-Parser'
}

{ #category : #'generated-accessing' }
LeAnnotationParser class >> cacheId [
	^'2026-12-18T15:39:42.112477-03:00'
]

{ #category : #'instance creation' }
LeAnnotationParser class >> createParserOnStream: aStream startingAt: anInteger [
	| parser |
	parser := super createParserOnStream: aStream startingAt: anInteger.
	(anInteger = self startingStateForChangesAnnotation
		or: [ anInteger = self startingStateForPageAnnotation ])
		ifTrue: [ parser scope: #path ].
	^ parser
]

{ #category : #generated }
LeAnnotationParser class >> definitionComment [
"%glr;
%prefix Le;
%root AnnotationParse;
%suffix Node;

%hierarchy Argument (
	AlignmentArgument
	CodeExpandedArgument
	DateArgument
	DbArgument
	ExpandedArgument
	FullArgument
	HeightArgument
	IdArgument
	LabelArgument
	NameArgument
	NoCodeArgument
	PreviewExpandedArgument
	PreviewHeightArgument
	PreviewShowArgument
	PreviewSelectArgument
	ReturnArgument
	ShowArgument
	PackageTagArgument
	CommitArgument
);
%hierarchy NameArgument (FileNameArgument ClassNameArgument PageNameArgument PackageNameArgument);
%hierarchy ClassNameArgument (MethodNameArgument);

%hierarchy Annotation (
	ClassAnnotation
	PackageAnnotation
	ExampleAnnotation
	MethodAnnotation
	ChangesAnnotation
	PageAnnotation
	TodoAnnotation
);

%excludes label path uuid;

%start ClassAnnotation ExampleAnnotation MethodAnnotation ChangesAnnotation PageAnnotation TodoAnnotation;

<className>
	: <isUppercase> ( <isLetter> | _ | <isDigit> ) *
	;
<unarySelector>
	: (<isLetter> | _ ) ( <isLetter> | _ | <isDigit> ) *
	;
<binarySelector>
	: ([\~\-\!\@\%\&\*\+\=\?\/\>\<\,] |(\\ [\~\-\!\@\%\&\*\+\=\\\|\?\/\>\<\,])) +
	;
<keywordSelector>
	: (<unarySelector> \:)+
	;
default path <selector>
	: \#? <unarySelector>
	| \#? <binarySelector>
	| \#? <keywordSelector>
	;
default path <integer>
	: \d+
	;
label <labelText>
	: ([^\|\}\\] | (\\ .))* \\?
	;
<whitespace>
	: \s+
	;
<name>
	: name
	;
default path <eq>
	: \=
	;
default path <label>
	: label
	;
<full>
	: full
	;
default path <expanded>
	: expanded
	;
default path <boolean>
	: true 
	| false
	;
default path <show>
	: show
	;
default path <height>
	: height
	;
default path <bar>
	: \|
	;
<return>
	: return
	;
<alignment>
	: alignment
	;
<previewShow>
	: previewShow
	;
<previewSelect>
	: previewSelect
	;
<previewExpanded>
	: previewExpanded
	;
<previewHeight>
	: previewHeight
	;
<noCode>
	: noCode
	;
<gtgt>
	: \>\>
	;
<codeExpanded>
	: codeExpanded
	;
<documentWidth>
	: documentWidth
	;
<fullWidth>
	: fullWidth
	;
<paragraphWidth>
	: paragraphWidth
	;
<class>
	: class(Trait)?
	;
path <path>
	: [^\|\}\=]+
	;
path default <db>
	: db
	;
default path <commit>
	: commit
	;
sha <commitId>
	: [0-9a-f]{4,40}
	;
uuid <uuid>
	: [0-9a-z]{1,25}
	;
<completed>
	: completed
	;
<due>
	: due
	;
<date>
	: \d{1,4} \-(1[0-2]|0[1-9])\-(0[1-9]|[12][0-9]|3[01])
	| (\d{1,4} (\-\d{0,2} (\-\d{0,2})? )? | \-\d{0,2} (\-\d{0,2})?)	# hack to handle partial dates
	;
path default <id>
	: id
	;
<packageName>
	: <isUppercase> ( <isLetter> | _ | <isDigit> | - ) *
	;
<tag>
	: tag
	;
PackageAnnotation 
	: PackageAnnotationItems {{}}
	;
PackageAnnotationItems
	
	: PackageAnnotationItems <bar> 'separator' PackageAnnotationItem 'item'
	| PackageAnnotationItem 'item'
	;
PackageAnnotationItem
	: PackageName
	| Label
	| Tag
	| Expanded
	| Show
	| Height
	;
Tag
	: <tag> 'name' <eq> 'equals' <packageName> 'value' {{PackageTagArgument}}
	;
PackageName
	: <name> 'name' <eq> 'equals' <packageName> 'value' {{PackageNameArgument}}
	| <packageName> 'value' {{PackageNameArgument}}
	;
ClassAnnotationItems
	: ClassAnnotationItems <bar> 'separator' ClassAnnotationItem 'item'
	| ClassAnnotationItem 'item'
	;
ClassAnnotationItem
	: ClassName
	| Label
	| Full
	| Expanded
	| Show
	| Height
	;
Height
	: <height> 'name' <eq> 'equals' <integer> 'value' {{HeightArgument}}
	;
Show
	: <show> 'name' <eq> 'equals' <selector> 'value' {{ShowArgument}}
	;
Expanded
	: <expanded> 'name' OptionalBooleanValue {{ExpandedArgument}}
	;
Full
	: <full> 'name' OptionalBooleanValue {{FullArgument}}
	;
Label
	: <label> 'name' SwitchToLabel <eq> 'equals' SwitchToDefault <labelText> 'value' {{LabelArgument}}
	;
SwitchToDefault
	: [self scope: #default. nil]
	;
SwitchToLabel
	: [self scope: #label. nil]
	;
ClassName
	: <name> 'name' <eq> 'equals' <className> 'value' <class> 'classToken'? {{ClassNameArgument}}
	| <className> 'value' <class> 'classToken'? {{ClassNameArgument}}
	;
ExampleAnnotation
	: ExampleAnnotationItems {{}}
	;
ExampleAnnotationItems
	: ExampleAnnotationItems <bar> 'separator' ExampleAnnotationItem 'item'
	| ExampleAnnotationItem 'item'
	;
ExampleAnnotationItem
	: MethodName
	| Expanded
	| Label
	| CodeExpanded
	| NoCode
	| PreviewHeight
	| PreviewExpanded
	| PreviewShow
	| PreviewSelect
	| Alignment
	| Return
	;
Return
	: <return> 'name' <eq> 'equals' <unarySelector> 'value' {{ReturnArgument}}
	;
Alignment
	: <alignment> 'name' <eq> 'equals' (<documentWidth> 'value' | <fullWidth> 'value' | <paragraphWidth> 'value') {{AlignmentArgument}}
	;
PreviewShow
	: <previewShow> 'name' <eq> 'equals' <selector> 'value' {{PreviewShowArgument}}
	;
PreviewSelect
	: <previewSelect> 'name' <eq> 'equals' <selector> 'value' {{PreviewSelectArgument}}
	;
PreviewExpanded
	: <previewExpanded> 'name' OptionalBooleanValue {{PreviewExpandedArgument}}
	;
OptionalBooleanValue
	: (<eq> 'equals' <boolean> 'value'?)?
	;
PreviewHeight
	: <previewHeight> 'name' <eq> 'equals' <integer> 'value' {{PreviewHeightArgument}}
	;
NoCode
	: <noCode> 'name' OptionalBooleanValue {{NoCodeArgument}}
	;
CodeExpanded
	: <codeExpanded> 'name' OptionalBooleanValue {{CodeExpandedArgument}}
	;
MethodAnnotation
	: MethodAnnotationItems {{}}
	;
MethodAnnotationItems
	: MethodAnnotationItems <bar> 'separator' MethodAnnotationItem 'item'
	| MethodAnnotationItem 'item'
	;
MethodAnnotationItem
	: MethodName
	| Label
	| Expanded
	| Show
	| Height
	;
MethodName
	: (<name> 'name' <eq> 'equals')? <className> 'value' <class> 'classToken'? <gtgt> 'gtGt' <selector> 'selector' {{MethodNameArgument}}
	;
ChangesAnnotation
	: ChangesAnnotationItems {{}}
	;
ChangesAnnotationItems
	: ChangesAnnotationItems <bar> 'separator' ChangesAnnotationItem 'item'
	| ChangesAnnotationItem 'item'
	;
ChangesAnnotationItem
	: Expanded
	| Show
	| Height
	| Path
	;
Path
	: (<name> 'name' <eq> 'equals')? <path> 'value' {{FileNameArgument}}
	;
PageAnnotation
	: PageAnnotationItems {{}}
	;
PageAnnotationItems
	: PageAnnotationItems <bar> 'separator' PageAnnotationItem 'item'
	| PageAnnotationItem 'item' 
	;
PageAnnotationItem
	: PageLabel
	| Db
	| Id
	| Commit
	| Label
	;
Id
	: <id> 'name' SwitchToUuid <eq> 'equals' SwitchToPath <uuid> 'value' {{IdArgument}}
	;
Db
	: <db> 'name' SwitchToUuid <eq> 'equals' SwitchToPath <uuid> 'value' {{DbArgument}}
	;
SwitchToUuid
	: [self scope: #uuid. nil]
	;
SwitchToSha
	: [self scope: #sha. nil]
	;
Commit
	: <commit> 'name' SwitchToSha <eq> 'equals' SwitchToPath <commitId> 'value' {{CommitArgument}}
	;
SwitchToPath
	: [self scope: #path. nil]
	;
PageLabel
	: <path> 'value' {{PageNameArgument}}
	| <name> 'name' <eq> 'equals' <path> 'value' {{PageNameArgument}}
	;
TodoAnnotation
	: TodoAnnotationItems {{}}
	;
TodoAnnotationItems
	: TodoAnnotationItems <bar> 'separator' TodoAnnotationItem 'item'
	| TodoAnnotationItem 'item'
	;
TodoAnnotationItem
	: Due
	| Completed
	| Label
	;
Completed
	: <completed> 'name' <eq> 'equals' <date> 'value'? {{DateArgument}}
	;
Due
	: <due> 'name' <eq> 'equals' <date> 'value'? {{DateArgument}}
	;
ClassAnnotation
	: ClassAnnotationItems {{}}
	;"
]

{ #category : #generated }
LeAnnotationParser class >> reduceTable [
^#(
	#(54 0 #reduceActionForSwitchToLabel1: 3729409 true) 
	#(64 0 #reduceActionForOptionalBooleanValue1: 4862977 false) 
	#(45 1 #reduceActionForPackageName2: 2911234 false) 
	#(41 1 #reduceActionForPackageAnnotation1: 2548737 false) 
	#(42 1 #reduceActionForPackageAnnotationItems2: 2603010 false) 
	#(43 1 #liftFirstValue: 2739203 false) 
	#(43 1 #liftFirstValue: 2739201 false) 
	#(43 1 #liftFirstValue: 2739206 false) 
	#(43 1 #liftFirstValue: 2739205 false) 
	#(43 1 #liftFirstValue: 2739204 false) 
	#(43 1 #liftFirstValue: 2739202 false) 
	#(55 1 #reduceActionForClassName3: 3776515 false) 
	#(91 1 #reduceActionForClassAnnotation1: 7099393 false) 
	#(46 1 #reduceActionForPackageAnnotationItems2: 3055618 false) 
	#(47 1 #liftFirstValue: 3181574 false) 
	#(47 1 #liftFirstValue: 3181573 false) 
	#(47 1 #liftFirstValue: 3181572 false) 
	#(47 1 #liftFirstValue: 3181571 false) 
	#(47 1 #liftFirstValue: 3181570 false) 
	#(47 1 #liftFirstValue: 3181569 false) 
	#(58 1 #liftFirstValue: 4143106 false) 
	#(58 1 #liftFirstValue: 4143107 false) 
	#(56 1 #reduceActionForExampleAnnotation1: 3955713 false) 
	#(57 1 #reduceActionForPackageAnnotationItems2: 4008962 false) 
	#(58 1 #liftFirstValue: 4143115 false) 
	#(58 1 #liftFirstValue: 4143114 false) 
	#(58 1 #liftFirstValue: 4143112 false) 
	#(58 1 #liftFirstValue: 4143113 false) 
	#(58 1 #liftFirstValue: 4143111 false) 
	#(58 1 #liftFirstValue: 4143110 false) 
	#(58 1 #liftFirstValue: 4143109 false) 
	#(58 1 #liftFirstValue: 4143108 false) 
	#(58 1 #liftFirstValue: 4143105 false) 
	#(70 1 #liftFirstValue: 5371909 false) 
	#(70 1 #liftFirstValue: 5371908 false) 
	#(70 1 #liftFirstValue: 5371907 false) 
	#(70 1 #liftFirstValue: 5371906 false) 
	#(68 1 #reduceActionForMethodAnnotation1: 5190657 false) 
	#(69 1 #reduceActionForPackageAnnotationItems2: 5241858 false) 
	#(70 1 #liftFirstValue: 5371905 false) 
	#(75 1 #reduceActionForPath1: 5855233 false) 
	#(74 1 #liftFirstValue: 5790723 false) 
	#(74 1 #liftFirstValue: 5790722 false) 
	#(74 1 #liftFirstValue: 5790721 false) 
	#(72 1 #reduceActionForChangesAnnotation1: 5603329 false) 
	#(73 1 #reduceActionForPackageAnnotationItems2: 5656578 false) 
	#(74 1 #liftFirstValue: 5790724 false) 
	#(85 1 #reduceActionForPageLabel1: 6600705 false) 
	#(81 0 #reduceActionForSwitchToUuid1: 6359041 true) 
	#(82 0 #reduceActionForSwitchToSha1: 6404097 true) 
	#(78 1 #liftFirstValue: 6105093 false) 
	#(76 1 #reduceActionForPageAnnotation1: 5935105 false) 
	#(77 1 #reduceActionForPackageAnnotationItems2: 5982210 false) 
	#(78 1 #liftFirstValue: 6105091 false) 
	#(78 1 #liftFirstValue: 6105090 false) 
	#(78 1 #liftFirstValue: 6105092 false) 
	#(78 1 #liftFirstValue: 6105089 false) 
	#(88 1 #liftFirstValue: 6891523 false) 
	#(86 1 #reduceActionForTodoAnnotation1: 6722561 false) 
	#(87 1 #reduceActionForPackageAnnotationItems2: 6769666 false) 
	#(88 1 #liftFirstValue: 6891522 false) 
	#(88 1 #liftFirstValue: 6891521 false) 
	#(64 1 #reduceActionForOptionalBooleanValue2: 4862978 false) 
	#(50 2 #reduceActionForExpanded1: 3425281 false) 
	#(55 2 #reduceActionForClassName4: 3776516 false) 
	#(51 2 #reduceActionForFull1: 3502081 false) 
	#(63 2 #reduceActionForPreviewExpanded1: 4764673 false) 
	#(66 2 #reduceActionForNoCode1: 5030913 false) 
	#(67 2 #reduceActionForCodeExpanded1: 5101569 false) 
	#(89 2 #reduceActionForCompleted1: 6943745 false) 
	#(90 2 #reduceActionForCompleted1: 7027713 false) 
	#(45 3 #reduceActionForPackageName1: 2911233 false) 
	#(53 0 #reduceActionForSwitchToDefault1: 3678209 true) 
	#(64 2 #reduceActionForOptionalBooleanValue3: 4862979 false) 
	#(49 3 #reduceActionForShow1: 3348481 false) 
	#(48 3 #reduceActionForHeight1: 3266561 false) 
	#(44 3 #reduceActionForTag1: 2827265 false) 
	#(42 3 #reduceActionForPackageAnnotationItems1: 2603009 false) 
	#(55 3 #reduceActionForClassName1: 3776513 false) 
	#(46 3 #reduceActionForPackageAnnotationItems1: 3055617 false) 
	#(71 3 #reduceActionForMethodName1: 5450753 false) 
	#(59 3 #reduceActionForReturn1: 4324353 false) 
	#(60 3 #reduceActionForAlignment1: 4412417 false) 
	#(60 3 #reduceActionForAlignment1: 4412418 false) 
	#(60 3 #reduceActionForAlignment1: 4412419 false) 
	#(61 3 #reduceActionForPreviewShow1: 4561921 false) 
	#(62 3 #reduceActionForPreviewSelect1: 4660225 false) 
	#(65 3 #reduceActionForPreviewHeight1: 4927489 false) 
	#(57 3 #reduceActionForPackageAnnotationItems1: 4008961 false) 
	#(69 3 #reduceActionForPackageAnnotationItems1: 5241857 false) 
	#(75 3 #reduceActionForPath2: 5855234 false) 
	#(73 3 #reduceActionForPackageAnnotationItems1: 5656577 false) 
	#(85 3 #reduceActionForPageLabel2: 6600706 false) 
	#(84 0 #reduceActionForSwitchToPath1: 6555649 true) 
	#(77 3 #reduceActionForPackageAnnotationItems1: 5982209 false) 
	#(89 3 #reduceActionForCompleted2: 6943746 false) 
	#(90 3 #reduceActionForCompleted2: 7027714 false) 
	#(87 3 #reduceActionForPackageAnnotationItems1: 6769665 false) 
	#(55 4 #reduceActionForClassName2: 3776514 false) 
	#(71 4 #reduceActionForMethodName2: 5450754 false) 
	#(52 5 #reduceActionForLabel1: 3566593 false) 
	#(71 5 #reduceActionForMethodName3: 5450755 false) 
	#(80 5 #reduceActionForDb1: 6265857 false) 
	#(83 5 #reduceActionForCommit1: 6447105 false) 
	#(79 5 #reduceActionForId1: 6172673 false) 
	#(71 6 #reduceActionForMethodName4: 5450756 false)
	).
]

{ #category : #generated }
LeAnnotationParser class >> scannerClass [
	^LeAnnotationScanner
]

{ #category : #generated }
LeAnnotationParser class >> startingStateForChangesAnnotation [
	^ 5
]

{ #category : #generated }
LeAnnotationParser class >> startingStateForClassAnnotation [
	^ 2
]

{ #category : #generated }
LeAnnotationParser class >> startingStateForExampleAnnotation [
	^ 3
]

{ #category : #generated }
LeAnnotationParser class >> startingStateForMethodAnnotation [
	^ 4
]

{ #category : #generated }
LeAnnotationParser class >> startingStateForPackageAnnotation [
	^ 1
]

{ #category : #generated }
LeAnnotationParser class >> startingStateForPageAnnotation [
	^ 6
]

{ #category : #generated }
LeAnnotationParser class >> startingStateForTodoAnnotation [
	^ 7
]

{ #category : #generated }
LeAnnotationParser class >> symbolNames [
	^ #('<className>' '<unarySelector>' '<selector>' '<integer>' '<labelText>' '<whitespace>' '<name>' '<eq>' '<label>' '<full>' '<expanded>' '<boolean>' '<show>' '<height>' '<bar>' '<return>' '<alignment>' '<previewShow>' '<previewSelect>' '<previewExpanded>' '<previewHeight>' '<noCode>' '<gtgt>' '<codeExpanded>' '<documentWidth>' '<fullWidth>' '<paragraphWidth>' '<class>' '<path>' '<db>' '<commit>' '<commitId>' '<uuid>' '<completed>' '<due>' '<date>' '<id>' '<packageName>' '<tag>' 'B e g i n' 'PackageAnnotation' 'PackageAnnotationItems' 'PackageAnnotationItem' 'Tag' 'PackageName' 'ClassAnnotationItems' 'ClassAnnotationItem' 'Height' 'Show' 'Expanded' 'Full' 'Label' 'SwitchToDefault' 'SwitchToLabel' 'ClassName' 'ExampleAnnotation' 'ExampleAnnotationItems' 'ExampleAnnotationItem' 'Return' 'Alignment' 'PreviewShow' 'PreviewSelect' 'PreviewExpanded' 'OptionalBooleanValue' 'PreviewHeight' 'NoCode' 'CodeExpanded' 'MethodAnnotation' 'MethodAnnotationItems' 'MethodAnnotationItem' 'MethodName' 'ChangesAnnotation' 'ChangesAnnotationItems' 'ChangesAnnotationItem' 'Path' 'PageAnnotation' 'PageAnnotationItems' 'PageAnnotationItem' 'Id' 'Db' 'SwitchToUuid' 'SwitchToSha' 'Commit' 'SwitchToPath' 'PageLabel' 'TodoAnnotation' 'TodoAnnotationItems' 'TodoAnnotationItem' 'Completed' 'Due' 'ClassAnnotation' 'E O F' 'error')
]

{ #category : #generated }
LeAnnotationParser class >> symbolTypes [
	^ #(#SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #SmaCCToken #LePackageAnnotationNode #LePackageAnnotationNode #OrderedCollection #LeArgumentNode #LePackageTagArgumentNode #LePackageNameArgumentNode #OrderedCollection #LeArgumentNode #LeHeightArgumentNode #LeShowArgumentNode #LeExpandedArgumentNode #LeFullArgumentNode #LeLabelArgumentNode nil nil #LeClassNameArgumentNode #LeExampleAnnotationNode #OrderedCollection #LeArgumentNode #LeReturnArgumentNode #LeAlignmentArgumentNode #LePreviewShowArgumentNode #LePreviewSelectArgumentNode #LePreviewExpandedArgumentNode #OrderedCollection #LePreviewHeightArgumentNode #LeNoCodeArgumentNode #LeCodeExpandedArgumentNode #LeMethodAnnotationNode #OrderedCollection #LeArgumentNode #LeMethodNameArgumentNode #LeChangesAnnotationNode #OrderedCollection #LeArgumentNode #LeFileNameArgumentNode #LePageAnnotationNode #OrderedCollection #LeArgumentNode #LeIdArgumentNode #LeDbArgumentNode nil nil #LeCommitArgumentNode nil #LePageNameArgumentNode #LeTodoAnnotationNode #OrderedCollection #LeArgumentNode #LeDateArgumentNode #LeDateArgumentNode #LeClassAnnotationNode #SmaCCToken #SmaCCErrorNode)
]

{ #category : #generated }
LeAnnotationParser class >> transitionTable [
^#(
#[1 0 33 0 7 0 37 0 9 0 41 0 11 0 45 0 13 0 49 0 14 0 53 0 38 0 57 0 39 0 61 0 41 0 65 0 42 0 69 0 43 0 69 0 44 0 69 0 45 0 69 0 48 0 69 0 49 0 69 0 50 0 69 0 52] 
#[1 0 97 0 1 0 101 0 7 0 37 0 9 0 105 0 10 0 41 0 11 0 45 0 13 0 49 0 14 0 109 0 46 0 113 0 47 0 113 0 48 0 113 0 49 0 113 0 50 0 113 0 51 0 113 0 52 0 113 0 55 0 141 0 91] 
#[1 0 145 0 1 0 149 0 7 0 37 0 9 0 41 0 11 0 153 0 16 0 157 0 17 0 161 0 18 0 165 0 19 0 169 0 20 0 173 0 21 0 177 0 22 0 181 0 24 0 201 0 50 0 201 0 52 0 193 0 56 0 197 0 57 0 201 0 58 0 201 0 59 0 201 0 60 0 201 0 61 0 201 0 62 0 201 0 63 0 201 0 65 0 201 0 66 0 201 0 67 0 201 0 71] 
#[1 0 145 0 1 0 149 0 7 0 37 0 9 0 41 0 11 0 45 0 13 0 49 0 14 1 9 0 48 1 9 0 49 1 9 0 50 1 9 0 52 1 1 0 68 1 5 0 69 1 9 0 70 1 9 0 71] 
#[1 1 17 0 7 0 41 0 11 0 45 0 13 0 49 0 14 1 21 0 29 1 45 0 48 1 45 0 49 1 45 0 50 1 37 0 72 1 41 0 73 1 45 0 74 1 45 0 75] 
#[1 1 53 0 7 0 37 0 9 1 57 0 29 1 61 0 30 1 65 0 31 1 69 0 37 1 85 0 52 1 77 0 76 1 81 0 77 1 85 0 78 1 85 0 79 1 85 0 80 1 85 0 83 1 85 0 85] 
#[1 0 37 0 9 1 105 0 34 1 109 0 35 1 125 0 52 1 117 0 86 1 121 0 87 1 125 0 88 1 125 0 89 1 125 0 90] 
#[0 1 137 0 8] 
#[1 0 6 0 8 1 141 0 54] 
#[1 1 145 0 8 0 10 0 15 1 149 0 64 0 10 0 92] 
#[0 1 153 0 8] 
#[0 1 157 0 8] 
#[0 0 14 0 15 0 92] 
#[0 1 161 0 8] 
#[0 0 0 0 92] 
#[1 1 165 0 15 0 18 0 92] 
#[0 0 22 0 15 0 92] 
#[0 0 26 0 15 0 92] 
#[0 0 30 0 15 0 92] 
#[0 0 34 0 15 0 92] 
#[0 0 38 0 15 0 92] 
#[0 0 42 0 15 0 92] 
#[0 0 46 0 15 0 92] 
#[1 0 50 0 15 1 169 0 28 0 50 0 92] 
#[0 1 173 0 8] 
#[1 1 145 0 8 0 10 0 15 1 177 0 64 0 10 0 92] 
#[1 1 181 0 15 0 54 0 92] 
#[0 0 58 0 15 0 92] 
#[0 0 62 0 15 0 92] 
#[0 0 66 0 15 0 92] 
#[0 0 70 0 15 0 92] 
#[0 0 74 0 15 0 92] 
#[0 0 78 0 15 0 92] 
#[0 0 82 0 15 0 92] 
#[0 0 0 0 92] 
#[1 1 185 0 23 1 189 0 28] 
#[0 1 193 0 8] 
#[0 1 197 0 8] 
#[0 1 201 0 8] 
#[0 1 205 0 8] 
#[0 1 209 0 8] 
#[1 1 145 0 8 0 10 0 15 1 213 0 64 0 10 0 92] 
#[0 1 217 0 8] 
#[1 1 145 0 8 0 10 0 15 1 221 0 64 0 10 0 92] 
#[1 1 145 0 8 0 10 0 15 1 225 0 64 0 10 0 92] 
#[0 0 86 0 15 0 92] 
#[0 0 90 0 15 0 92] 
#[0 0 0 0 92] 
#[1 1 229 0 15 0 94 0 92] 
#[0 0 98 0 15 0 92] 
#[0 0 102 0 15 0 92] 
#[0 0 106 0 15 0 92] 
#[0 0 110 0 15 0 92] 
#[0 0 114 0 15 0 92] 
#[0 0 118 0 15 0 92] 
#[0 0 122 0 15 0 92] 
#[0 0 126 0 15 0 92] 
#[0 0 130 0 15 0 92] 
#[0 0 134 0 15 0 92] 
#[0 0 138 0 15 0 92] 
#[0 0 142 0 15 0 92] 
#[0 0 146 0 15 0 92] 
#[0 0 150 0 15 0 92] 
#[0 0 0 0 92] 
#[1 1 233 0 15 0 154 0 92] 
#[0 0 158 0 15 0 92] 
#[0 0 162 0 15 0 92] 
#[0 1 237 0 8] 
#[0 0 166 0 15 0 92] 
#[0 0 170 0 15 0 92] 
#[0 0 174 0 15 0 92] 
#[0 0 178 0 15 0 92] 
#[0 0 0 0 92] 
#[1 1 241 0 15 0 182 0 92] 
#[0 0 186 0 15 0 92] 
#[0 0 190 0 15 0 92] 
#[0 1 245 0 8] 
#[0 0 194 0 15 0 92] 
#[1 0 198 0 8 1 249 0 81] 
#[1 0 202 0 8 1 253 0 82] 
#[1 0 198 0 8 2 1 0 81] 
#[0 0 206 0 15 0 92] 
#[0 0 0 0 92] 
#[1 2 5 0 15 0 210 0 92] 
#[0 0 214 0 15 0 92] 
#[0 0 218 0 15 0 92] 
#[0 0 222 0 15 0 92] 
#[0 0 226 0 15 0 92] 
#[0 0 230 0 15 0 92] 
#[0 2 9 0 8] 
#[0 2 13 0 8] 
#[0 0 234 0 15 0 92] 
#[0 0 0 0 92] 
#[1 2 17 0 15 0 238 0 92] 
#[0 0 242 0 15 0 92] 
#[0 0 246 0 15 0 92] 
#[0 0 250 0 15 0 92] 
#[0 2 21 0 38] 
#[0 2 25 0 8] 
#[1 2 29 0 12 0 254 0 15 0 254 0 92] 
#[0 1 2 0 15 0 92] 
#[0 2 33 0 3] 
#[0 2 37 0 4] 
#[0 2 41 0 38] 
#[1 0 33 0 7 0 37 0 9 0 41 0 11 0 45 0 13 0 49 0 14 0 53 0 38 0 57 0 39 2 45 0 43 2 45 0 44 2 45 0 45 2 45 0 48 2 45 0 49 2 45 0 50 2 45 0 52] 
#[0 1 6 0 15 0 92] 
#[0 2 49 0 1] 
#[0 1 10 0 15 0 92] 
#[1 0 97 0 1 0 101 0 7 0 37 0 9 0 105 0 10 0 41 0 11 0 45 0 13 0 49 0 14 2 53 0 47 2 53 0 48 2 53 0 49 2 53 0 50 2 53 0 51 2 53 0 52 2 53 0 55] 
#[0 2 57 0 3] 
#[0 2 61 0 23] 
#[0 2 65 0 1] 
#[0 2 69 0 2] 
#[1 2 73 0 25 2 77 0 26 2 81 0 27] 
#[0 2 85 0 3] 
#[0 2 89 0 3] 
#[0 1 14 0 15 0 92] 
#[0 2 93 0 4] 
#[0 1 18 0 15 0 92] 
#[0 1 22 0 15 0 92] 
#[1 0 145 0 1 0 149 0 7 0 37 0 9 0 41 0 11 0 153 0 16 0 157 0 17 0 161 0 18 0 165 0 19 0 169 0 20 0 173 0 21 0 177 0 22 0 181 0 24 2 97 0 50 2 97 0 52 2 97 0 58 2 97 0 59 2 97 0 60 2 97 0 61 2 97 0 62 2 97 0 63 2 97 0 65 2 97 0 66 2 97 0 67 2 97 0 71] 
#[1 0 145 0 1 0 149 0 7 0 37 0 9 0 41 0 11 0 45 0 13 0 49 0 14 2 101 0 48 2 101 0 49 2 101 0 50 2 101 0 52 2 101 0 70 2 101 0 71] 
#[0 2 105 0 29] 
#[1 1 17 0 7 0 41 0 11 0 45 0 13 0 49 0 14 1 21 0 29 2 109 0 48 2 109 0 49 2 109 0 50 2 109 0 74 2 109 0 75] 
#[0 2 113 0 29] 
#[0 2 117 0 8] 
#[0 2 121 0 8] 
#[0 2 125 0 8] 
#[1 1 53 0 7 0 37 0 9 1 57 0 29 1 61 0 30 1 65 0 31 1 69 0 37 2 129 0 52 2 129 0 78 2 129 0 79 2 129 0 80 2 129 0 83 2 129 0 85] 
#[1 1 26 0 15 2 133 0 36 1 26 0 92] 
#[1 1 30 0 15 2 137 0 36 1 30 0 92] 
#[1 0 37 0 9 1 105 0 34 1 109 0 35 2 141 0 52 2 141 0 88 2 141 0 89 2 141 0 90] 
#[0 1 34 0 15 0 92] 
#[1 1 38 0 5 2 145 0 53] 
#[0 1 42 0 15 0 92] 
#[0 1 46 0 15 0 92] 
#[0 1 50 0 15 0 92] 
#[0 1 54 0 15 0 92] 
#[0 1 58 0 15 0 92] 
#[1 1 62 0 15 2 149 0 28 1 62 0 92] 
#[0 1 66 0 15 0 92] 
#[0 1 70 0 15 0 92] 
#[0 2 153 0 3] 
#[1 2 157 0 23 2 161 0 28] 
#[0 1 74 0 15 0 92] 
#[0 1 78 0 15 0 92] 
#[0 1 82 0 15 0 92] 
#[0 1 86 0 15 0 92] 
#[0 1 90 0 15 0 92] 
#[0 1 94 0 15 0 92] 
#[0 1 98 0 15 0 92] 
#[0 1 102 0 15 0 92] 
#[0 1 106 0 15 0 92] 
#[0 1 110 0 15 0 92] 
#[0 1 114 0 15 0 92] 
#[0 1 118 0 15 0 92] 
#[1 1 122 0 33 2 165 0 84] 
#[1 1 122 0 32 2 169 0 84] 
#[1 1 122 0 33 2 173 0 84] 
#[0 1 126 0 15 0 92] 
#[0 1 130 0 15 0 92] 
#[0 1 134 0 15 0 92] 
#[0 1 138 0 15 0 92] 
#[0 2 177 0 5] 
#[0 1 142 0 15 0 92] 
#[0 1 146 0 15 0 92] 
#[0 2 181 0 3] 
#[0 2 185 0 23] 
#[0 2 189 0 33] 
#[0 2 193 0 32] 
#[0 2 197 0 33] 
#[0 1 150 0 15 0 92] 
#[0 1 154 0 15 0 92] 
#[0 2 201 0 3] 
#[0 1 158 0 15 0 92] 
#[0 1 162 0 15 0 92] 
#[0 1 166 0 15 0 92] 
#[0 1 170 0 15 0 92]
	).
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForAlignment1: nodes [
	| result |
	result := LeAlignmentArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForChangesAnnotation1: nodes [
	| result |
	result := LeChangesAnnotationNode new.
	result addTokens: ((nodes at: 1) at: 1) to: result separators.
	result addNodes: ((nodes at: 1) at: 2) to: result items.
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForClassAnnotation1: nodes [
	| result |
	result := LeClassAnnotationNode new.
	result addTokens: ((nodes at: 1) at: 1) to: result separators.
	result addNodes: ((nodes at: 1) at: 2) to: result items.
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForClassName1: nodes [
	| result |
	result := LeClassNameArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForClassName2: nodes [
	| result |
	result := LeClassNameArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	result classToken: (nodes at: 4).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForClassName3: nodes [
	| result |
	result := LeClassNameArgumentNode new.
	result value: (nodes at: 1).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForClassName4: nodes [
	| result |
	result := LeClassNameArgumentNode new.
	result value: (nodes at: 1).
	result classToken: (nodes at: 2).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForCodeExpanded1: nodes [
	| result |
	result := LeCodeExpandedArgumentNode new.
	result name: (nodes at: 1).
	result equals: ((nodes at: 2) at: 1).
	result value: ((nodes at: 2) at: 2).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForCommit1: nodes [
	| result |
	result := LeCommitArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 3).
	result value: (nodes at: 5).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForCompleted1: nodes [
	| result |
	result := LeDateArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForCompleted2: nodes [
	| result |
	result := LeDateArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForDb1: nodes [
	| result |
	result := LeDbArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 3).
	result value: (nodes at: 5).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForExampleAnnotation1: nodes [
	| result |
	result := LeExampleAnnotationNode new.
	result addTokens: ((nodes at: 1) at: 1) to: result separators.
	result addNodes: ((nodes at: 1) at: 2) to: result items.
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForExpanded1: nodes [
	| result |
	result := LeExpandedArgumentNode new.
	result name: (nodes at: 1).
	result equals: ((nodes at: 2) at: 1).
	result value: ((nodes at: 2) at: 2).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForFull1: nodes [
	| result |
	result := LeFullArgumentNode new.
	result name: (nodes at: 1).
	result equals: ((nodes at: 2) at: 1).
	result value: ((nodes at: 2) at: 2).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForHeight1: nodes [
	| result |
	result := LeHeightArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForId1: nodes [
	| result |
	result := LeIdArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 3).
	result value: (nodes at: 5).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForLabel1: nodes [
	| result |
	result := LeLabelArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 3).
	result value: (nodes at: 5).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForMethodAnnotation1: nodes [
	| result |
	result := LeMethodAnnotationNode new.
	result addTokens: ((nodes at: 1) at: 1) to: result separators.
	result addNodes: ((nodes at: 1) at: 2) to: result items.
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForMethodName1: nodes [
	| result |
	result := LeMethodNameArgumentNode new.
	result value: (nodes at: 1).
	result gtGt: (nodes at: 2).
	result selector: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForMethodName2: nodes [
	| result |
	result := LeMethodNameArgumentNode new.
	result value: (nodes at: 1).
	result classToken: (nodes at: 2).
	result gtGt: (nodes at: 3).
	result selector: (nodes at: 4).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForMethodName3: nodes [
	| result |
	result := LeMethodNameArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	result gtGt: (nodes at: 4).
	result selector: (nodes at: 5).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForMethodName4: nodes [
	| result |
	result := LeMethodNameArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	result classToken: (nodes at: 4).
	result gtGt: (nodes at: 5).
	result selector: (nodes at: 6).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForNoCode1: nodes [
	| result |
	result := LeNoCodeArgumentNode new.
	result name: (nodes at: 1).
	result equals: ((nodes at: 2) at: 1).
	result value: ((nodes at: 2) at: 2).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForOptionalBooleanValue1: nodes [
	| result |
	result := Array new: 2.
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForOptionalBooleanValue2: nodes [
	| result |
	result := Array new: 2.
	result at: 1 put: (nodes at: 1).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForOptionalBooleanValue3: nodes [
	| result |
	result := Array new: 2.
	result at: 1 put: (nodes at: 1).
	result at: 2 put: (nodes at: 2).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPackageAnnotation1: nodes [
	| result |
	result := LePackageAnnotationNode new.
	result addTokens: ((nodes at: 1) at: 1) to: result separators.
	result addNodes: ((nodes at: 1) at: 2) to: result items.
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPackageAnnotationItems1: nodes [
	| result |
	result := nodes at: 1.
	self add: (nodes at: 2) to: (result at: 1).
	self add: (nodes at: 3) to: (result at: 2).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPackageAnnotationItems2: nodes [
	| result |
	result := Array new: 2.
	result at: 1 put: (OrderedCollection new: 2).
	result at: 2 put: (OrderedCollection new: 2).
	self add: (nodes at: 1) to: (result at: 2).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPackageName1: nodes [
	| result |
	result := LePackageNameArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPackageName2: nodes [
	| result |
	result := LePackageNameArgumentNode new.
	result value: (nodes at: 1).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPageAnnotation1: nodes [
	| result |
	result := LePageAnnotationNode new.
	result addTokens: ((nodes at: 1) at: 1) to: result separators.
	result addNodes: ((nodes at: 1) at: 2) to: result items.
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPageLabel1: nodes [
	| result |
	result := LePageNameArgumentNode new.
	result value: (nodes at: 1).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPageLabel2: nodes [
	| result |
	result := LePageNameArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPath1: nodes [
	| result |
	result := LeFileNameArgumentNode new.
	result value: (nodes at: 1).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPath2: nodes [
	| result |
	result := LeFileNameArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPreviewExpanded1: nodes [
	| result |
	result := LePreviewExpandedArgumentNode new.
	result name: (nodes at: 1).
	result equals: ((nodes at: 2) at: 1).
	result value: ((nodes at: 2) at: 2).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPreviewHeight1: nodes [
	| result |
	result := LePreviewHeightArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPreviewSelect1: nodes [
	| result |
	result := LePreviewSelectArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForPreviewShow1: nodes [
	| result |
	result := LePreviewShowArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForReturn1: nodes [
	| result |
	result := LeReturnArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForShow1: nodes [
	| result |
	result := LeShowArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForSwitchToDefault1: nodes [
	self scope: #default.
	^ nil
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForSwitchToLabel1: nodes [
	self scope: #label.
	^ nil
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForSwitchToPath1: nodes [
	self scope: #path.
	^ nil
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForSwitchToSha1: nodes [
	self scope: #sha.
	^ nil
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForSwitchToUuid1: nodes [
	self scope: #uuid.
	^ nil
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForTag1: nodes [
	| result |
	result := LePackageTagArgumentNode new.
	result name: (nodes at: 1).
	result equals: (nodes at: 2).
	result value: (nodes at: 3).
	^ result
]

{ #category : #'generated-reduction actions' }
LeAnnotationParser >> reduceActionForTodoAnnotation1: nodes [
	| result |
	result := LeTodoAnnotationNode new.
	result addTokens: ((nodes at: 1) at: 1) to: result separators.
	result addNodes: ((nodes at: 1) at: 2) to: result items.
	^ result
]

{ #category : #testing }
LeAnnotationParser >> tryAllTokens [
	^ true
]
