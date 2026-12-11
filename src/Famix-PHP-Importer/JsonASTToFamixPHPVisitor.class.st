"
I turn the JSON AST of PHP files (nikic/php-parser, names resolved) into the declarations of a FamixPHPModel: namespaces, classes, interfaces, traits, enums and their values, functions, methods, attributes (properties, class constants, promoted constructor parameters), global constants, parameters, local, implicit (`$this`) and global variables, comments, and source anchors.

A node is a Dictionary with a `nodeType` ('Stmt_Class'…): `#visit:` sends `visit<nodeType without _>:` (`#visitStmtClass:`) when I understand it, otherwise visits the node's children. References (extends, calls, accesses, types) are not handled yet.

Collaborators: FamixPHPImporter creates me on its model and sends me `#visitFile:ast:` for each file, in the error context of that file. FamixPHPModel and its entities.

Invariants:
- `contexts` is the stack of the entities enclosing the node being visited (namespace, type, behaviour); it is empty at the top of a file.
- one FamixPHPNamespace per namespace name, shared by all files; 'A\B' is the namespace B inside the namespace A.
- one global variable per name, in no namespace (PHP global variables are not namespaced).
- a variable is created at its first occurrence in its behaviour, unless it is a parameter or declared `global`.
- source anchors are FamixPHPIndexedFileAnchor: the file relative to the model's root folder, 1-based positions.

Not handled yet: anonymous classes, closures and arrow functions (skipped with their content), `define()`.

Main API:
```st
visitor := JsonASTToFamixPHPVisitor on: aFamixPHPModel.
visitor visitFile: aFileReference ast: anArrayOfStatements.
```
"
Class {
	#name : 'JsonASTToFamixPHPVisitor',
	#superclass : 'Object',
	#instVars : [
		'model',
		'fileName',
		'contexts',
		'namespaces',
		'globals',
		'declaredGlobals',
		'currentNamespace',
		'currentBehaviour'
	],
	#category : 'Famix-PHP-Importer-Visitor',
	#package : 'Famix-PHP-Importer',
	#tag : 'Visitor'
}

{ #category : 'flags' }
JsonASTToFamixPHPVisitor class >> modifierAbstract [

	^ 16
]

{ #category : 'flags' }
JsonASTToFamixPHPVisitor class >> modifierFinal [

	^ 32
]

{ #category : 'flags' }
JsonASTToFamixPHPVisitor class >> modifierPrivate [

	^ 4
]

{ #category : 'flags' }
JsonASTToFamixPHPVisitor class >> modifierProtected [

	^ 2
]

{ #category : 'flags' }
JsonASTToFamixPHPVisitor class >> modifierPublic [
	"nikic/php-parser Modifiers::PUBLIC"

	^ 1
]

{ #category : 'flags' }
JsonASTToFamixPHPVisitor class >> modifierStatic [

	^ 8
]

{ #category : 'instance creation' }
JsonASTToFamixPHPVisitor class >> on: aFamixPHPModel [

	^ self new model: aFamixPHPModel
]

{ #category : 'private - entities' }
JsonASTToFamixPHPVisitor >> anchor: anEntity from: aNode [
	"Answers anEntity"

	^ self
		  anchor: anEntity
		  startPos: ((aNode at: 'attributes') at: 'startFilePos')
		  endPos: ((aNode at: 'attributes') at: 'endFilePos')
]

{ #category : 'private - entities' }
JsonASTToFamixPHPVisitor >> anchor: anEntity startPos: startFilePos endPos: endFilePos [
	"Answers anEntity. File positions of the parser start at 0, those of Famix at 1"

	anEntity sourceAnchor: (model newIndexedFileAnchor
			 fileName: fileName;
			 startPos: startFilePos + 1;
			 endPos: endFilePos + 1;
			 yourself).
	^ anEntity
]

{ #category : 'private - entities' }
JsonASTToFamixPHPVisitor >> commentsOf: aNode to: anEntity [

	((aNode at: 'attributes') at: 'comments' ifAbsent: [ #(  ) ]) do: [ :comment |
		self anchor: (model newComment commentedEntity: anEntity) startPos: (comment at: 'filePos') endPos: (comment at: 'endFilePos') ]
]

{ #category : 'private - context' }
JsonASTToFamixPHPVisitor >> currentBehaviour [
	"The function or method being visited, nil outside any"

	^ currentBehaviour
]

{ #category : 'private - context' }
JsonASTToFamixPHPVisitor >> currentEntity [
	"nil at the top of a file, outside any namespace"

	^ contexts ifEmpty: [ nil ] ifNotEmpty: [ contexts last ]
]

{ #category : 'private - context' }
JsonASTToFamixPHPVisitor >> currentNamespace [
	"The namespace being visited, nil outside any"

	^ currentNamespace
]

{ #category : 'private - entities' }
JsonASTToFamixPHPVisitor >> declare: anEntity from: aNode [
	"Names anEntity after aNode, gives it its anchor and comments"

	anEntity name: ((aNode at: 'name') at: 'name').
	self anchor: anEntity from: aNode.
	self commentsOf: aNode to: anEntity.
	^ anEntity
]

{ #category : 'private - entities' }
JsonASTToFamixPHPVisitor >> globalNamed: aName [

	^ globals at: aName ifAbsentPut: [ model newGlobalVariableNamed: aName ]
]

{ #category : 'private - context' }
JsonASTToFamixPHPVisitor >> in: anEntity do: aBlock [

	contexts addLast: anEntity.
	aBlock ensure: [ contexts removeLast ]
]

{ #category : 'initialization' }
JsonASTToFamixPHPVisitor >> initialize [

	super initialize.
	contexts := OrderedCollection new.
	namespaces := Dictionary new.
	globals := Dictionary new.
	declaredGlobals := Dictionary new
]

{ #category : 'accessing' }
JsonASTToFamixPHPVisitor >> model [

	^ model
]

{ #category : 'accessing' }
JsonASTToFamixPHPVisitor >> model: aFamixPHPModel [

	model := aFamixPHPModel
]

{ #category : 'private - entities' }
JsonASTToFamixPHPVisitor >> namespaceNamed: aQualifiedName [
	"'A\B' is the namespace B in the namespace A"

	^ namespaces at: aQualifiedName ifAbsentPut: [
			  | segments namespace |
			  segments := $\ split: aQualifiedName.
			  namespace := model newNamespaceNamed: segments last.
			  segments size > 1 ifTrue: [ namespace parentPackage: (self namespaceNamed: ($\ join: segments allButLast)) ].
			  namespace ]
]

{ #category : 'private - entities' }
JsonASTToFamixPHPVisitor >> variableNamed: aName in: aBehaviour from: aNode [
	"The parameter, implicit ($this, in a method) or local variable aName of aBehaviour, created at its first occurrence, or the global variable if aBehaviour declared it global"

	((declaredGlobals at: aBehaviour ifAbsent: [ #(  ) ]) includes: aName) ifTrue: [ ^ self globalNamed: aName ].
	aName = 'this' ifTrue: [
			^ aBehaviour implicitVariables
				  ifEmpty: [ (model newImplicitVariableNamed: aName) parentBehaviouralEntity: aBehaviour ]
				  ifNotEmpty: [ :variables | variables anyOne ] ].
	^ aBehaviour parameters , aBehaviour localVariables
		  detect: [ :variable | variable name = aName ]
		  ifNone: [ (self anchor: (model newLocalVariableNamed: aName) from: aNode) parentBehaviouralEntity: aBehaviour ]
]

{ #category : 'private - entities' }
JsonASTToFamixPHPVisitor >> visibilityFrom: flags [

	(flags anyMask: self class modifierPrivate) ifTrue: [ ^ #private ].
	(flags anyMask: self class modifierProtected) ifTrue: [ ^ #protected ].
	^ #public
]

{ #category : 'visiting' }
JsonASTToFamixPHPVisitor >> visit: aNodeOrCollection [
	"A node is a Dictionary with a nodeType; Arrays hold nodes; anything else is a leaf value"

	aNodeOrCollection isDictionary ifTrue: [ ^ self visitNode: aNodeOrCollection ].
	aNodeOrCollection isArray ifTrue: [ aNodeOrCollection do: [ :each | self visit: each ] ]
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitBehaviour: aBehaviour from: aNode [
	"An abstract method has no statements (stmts is nil)"

	currentBehaviour := aBehaviour.
	[
		self in: aBehaviour do: [
				self visit: (aNode at: 'params').
				self visit: (aNode at: 'stmts') ] ] ensure: [ currentBehaviour := nil ].
	aBehaviour signature: (String streamContents: [ :stream |
				 stream << aBehaviour name << '('.
				 aBehaviour parameters do: [ :parameter | stream << '$' << parameter name ] separatedBy: [ stream << ', ' ].
				 stream << ')' ])
]

{ #category : 'visiting' }
JsonASTToFamixPHPVisitor >> visitChildren: aNode [

	aNode keysAndValuesDo: [ :key :value | key = 'attributes' ifFalse: [ self visit: value ] ]
]

{ #category : 'visiting - skipped' }
JsonASTToFamixPHPVisitor >> visitExprArrowFunction: aNode [
	"Not handled yet, with its content"

	
]

{ #category : 'visiting - skipped' }
JsonASTToFamixPHPVisitor >> visitExprClosure: aNode [
	"Not handled yet, with its content"

	
]

{ #category : 'visiting - variables' }
JsonASTToFamixPHPVisitor >> visitExprVariable: aNode [
	"The name of a variable variable ($$x) is an expression, not a String: not handled yet"

	| name |
	name := aNode at: 'name'.
	name isString ifFalse: [ ^ self ].
	self currentBehaviour
		ifNil: [ self globalNamed: name ]
		ifNotNil: [ :behaviour | self variableNamed: name in: behaviour from: aNode ]
]

{ #category : 'api' }
JsonASTToFamixPHPVisitor >> visitFile: aFileReference ast: statements [

	fileName := (aFileReference relativeTo: model rootFolder asFileReference) pathString.
	contexts := OrderedCollection new.
	currentNamespace := nil.
	currentBehaviour := nil.
	self visit: statements
]

{ #category : 'visiting' }
JsonASTToFamixPHPVisitor >> visitNode: aNode [

	| selector |
	selector := ('visit' , ((aNode at: 'nodeType') copyWithout: $_) , ':') asSymbol.
	(self respondsTo: selector) ifTrue: [ ^ self perform: selector with: aNode ].
	self visitChildren: aNode
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitParam: aNode [
	"A parameter of a constructor with a visibility (flags) is also an attribute of the class: constructor promotion"

	| name |
	name := (aNode at: 'var') at: 'name'.
	(self anchor: (model newParameterNamed: name) from: aNode) parentBehaviouralEntity: self currentBehaviour.
	(aNode at: 'flags') = 0 ifTrue: [ ^ self ].
	(self anchor: (model newAttributeNamed: name) from: aNode)
		parentType: self currentBehaviour parentType;
		visibility: (self visibilityFrom: (aNode at: 'flags'))
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtClass: aNode [
	"An anonymous class (new class {...}) has no name: not handled yet"

	| class flags |
	(aNode at: 'name') ifNil: [ ^ self ].
	class := self visitType: model newClass from: aNode.
	flags := aNode at: 'flags'.
	class isAbstract: (flags anyMask: self class modifierAbstract).
	class isFinal: (flags anyMask: self class modifierFinal)
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtClassConst: aNode [

	| flags |
	flags := aNode at: 'flags'.
	(aNode at: 'consts') do: [ :constant |
			| attribute |
			attribute := self declare: model newAttribute from: constant.
			self commentsOf: aNode to: attribute.
			attribute
				parentType: self currentEntity;
				visibility: (self visibilityFrom: flags);
				isClassSide: true;
				isConstant: true ]
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtClassMethod: aNode [

	| method flags |
	method := self declare: model newMethod from: aNode.
	flags := aNode at: 'flags'.
	method
		parentType: self currentEntity;
		visibility: (self visibilityFrom: flags);
		isClassSide: (flags anyMask: self class modifierStatic);
		isAbstract: (flags anyMask: self class modifierAbstract);
		isFinal: (flags anyMask: self class modifierFinal).
	method name = '__construct' ifTrue: [ method kind: #constructor ].
	self visitBehaviour: method from: aNode
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtConst: aNode [
	"const X = 1; in a namespace or at the top of a file"

	(aNode at: 'consts') do: [ :constant |
			| global |
			global := self declare: model newGlobalVariable from: constant.
			self commentsOf: aNode to: global.
			global
				parentScope: self currentNamespace;
				isConstant: true ]
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtEnum: aNode [

	self visitType: model newEnum from: aNode
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtEnumCase: aNode [

	(self declare: model newEnumValue from: aNode) parentEnum: self currentEntity
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtFunction: aNode [

	| function |
	function := self declare: model newFunction from: aNode.
	function functionOwner: self currentNamespace.
	self visitBehaviour: function from: aNode
]

{ #category : 'visiting - variables' }
JsonASTToFamixPHPVisitor >> visitStmtGlobal: aNode [
	"global $x; in a behaviour: $x is the global variable, not a local one"

	(aNode at: 'vars') do: [ :variable |
			(declaredGlobals at: self currentBehaviour ifAbsentPut: [ Set new ]) add: (variable at: 'name').
			self globalNamed: (variable at: 'name') ]
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtInterface: aNode [

	self visitType: model newInterface from: aNode
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtNamespace: aNode [
	"A namespace without name is the global namespace: its statements are in no namespace"

	(aNode at: 'name') ifNil: [ ^ self visit: (aNode at: 'stmts') ].
	currentNamespace := self namespaceNamed: ((aNode at: 'name') at: 'name').
	[ self in: currentNamespace do: [ self visit: (aNode at: 'stmts') ] ] ensure: [ currentNamespace := nil ]
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtProperty: aNode [

	| flags |
	flags := aNode at: 'flags'.
	(aNode at: 'props') do: [ :property |
			| attribute |
			attribute := self declare: model newAttribute from: property.
			self commentsOf: aNode to: attribute.
			attribute
				parentType: self currentEntity;
				visibility: (self visibilityFrom: flags);
				isClassSide: (flags anyMask: self class modifierStatic) ]
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitStmtTrait: aNode [

	self visitType: model newTrait from: aNode
]

{ #category : 'visiting - declarations' }
JsonASTToFamixPHPVisitor >> visitType: aType from: aNode [
	"The namespace is both the package and the container of the type, which qualifies its mooseName"

	self declare: aType from: aNode.
	aType
		parentPackage: self currentNamespace;
		typeContainer: self currentNamespace.
	self in: aType do: [ self visit: (aNode at: 'stmts') ].
	^ aType
]
