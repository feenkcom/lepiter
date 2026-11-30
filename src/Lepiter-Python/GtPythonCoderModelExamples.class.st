Class {
	#name : #GtPythonCoderModelExamples,
	#superclass : #Object,
	#traits : 'TAssertable',
	#classTraits : 'TAssertable classTrait',
	#category : #'Lepiter-Python-Examples'
}

{ #category : #examples }
GtPythonCoderModelExamples >> pageVariablesSentAndReturned [
	"The page variables (Symbol names) that a Python snippet reads are sent to Python, and the ones it assigns are returned to the page.
	The parsed names are Strings"

	<gtExample>
	<return: #GtPythonCoderModel>
	| coder bindings visitor |
	coder := GtPythonCoderModel new.
	bindings := {PBBinding key: #x wrap: 42.
			PBBinding key: #y wrap: 7}.

	visitor := GtPythonVarNodeVisitor new.
	visitor accept: (PythonParser parseWithErrors: 'z = x + 1').
	self
		assert: ((coder bindingsReadFrom: bindings by: visitor) collect: [ :each | each key ]) asArray
		equals: #(#x).
	self assert: (coder bindingsAssignedFrom: bindings by: visitor) isEmpty.

	visitor := GtPythonVarNodeVisitor new.
	visitor accept: (PythonParser parseWithErrors: 'y = 7').
	self
		assert: ((coder bindingsAssignedFrom: bindings by: visitor) collect: [ :each | each key ]) asArray
		equals: #(#y).
	^ coder
]

{ #category : #examples }
GtPythonCoderModelExamples >> renamePageVariable [
	"Renaming a page variable in a Pharo snippet renames it in the Python snippets of the page too; the name is a Symbol"

	<gtExample>
	<return: #GtPythonCoderModel>
	| coder |
	coder := GtPythonCoderModel new.
	coder currentSourceString: 'x = x + 1
y = x'.
	coder renameImplicitTemporary: #x to: 'z'.
	self assert: coder currentSourceString equals: 'z = z + 1
y = z'.
	^ coder
]

{ #category : #examples }
GtPythonCoderModelExamples >> returnWithAssignment [
	"Ensure that the python parser indicates the last statement in the script is a statement with the correct value"

	<gtExample>
	<return: #PyFileNode>
	| ast source lastStatement |
	source := 'def my_log():
    return 1
x = 42'.

	ast := PythonParser parseWithErrors: source.
	lastStatement := ast statements last.
	self assert: lastStatement isValueStatement.
	^ ast
]

{ #category : #examples }
GtPythonCoderModelExamples >> returnWithFunction [
	"Ensure that the python parser indicates the last statement in the script is not a statement"

	<gtExample>
	<return: #PyFileNode>
	| ast source lastStatement |
	source := 'def my_log():
    return 1
'.

	ast := PythonParser parseWithErrors: source.
	lastStatement := ast statements last.
	self deny: lastStatement isValueStatement.
	^ ast
]

{ #category : #examples }
GtPythonCoderModelExamples >> returnWithImport [
	"Ensure that the python parser indicates the last statement in the script is not a statement"

	<gtExample>
	<return: #PyFileNode>
	| ast source lastStatement |
	source := 'import exif
'.

	ast := PythonParser parseWithErrors: source.
	lastStatement := ast statements last.
	self deny: lastStatement isValueStatement.
	^ ast
]

{ #category : #examples }
GtPythonCoderModelExamples >> returnWithImportFrom [
	"Ensure that the python parser indicates the last statement in the script is not a statement"

	<gtExample>
	<return: #PyFileNode>
	| ast source lastStatement |
	source := 'from exif import Image
'.

	ast := PythonParser parseWithErrors: source.
	lastStatement := ast statements last.
	self deny: lastStatement isValueStatement.
	^ ast
]

{ #category : #examples }
GtPythonCoderModelExamples >> returnWithStatement [
	"Ensure that the python parser indicates the last statement in the script is a statement with the correct value"

	<gtExample>
	<return: #PyFileNode>
	| ast source lastStatement |
	source := 'def my_log():
    return 1
42'.

	ast := PythonParser parseWithErrors: source.
	lastStatement := ast statements last.
	self assert: lastStatement isValueStatement.
	self assert: lastStatement expression numberToken value equals: '42'.
	^ ast
]
