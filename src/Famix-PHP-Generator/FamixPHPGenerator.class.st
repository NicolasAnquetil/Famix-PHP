"
I generate the Famix meta-model of PHP (prefix FamixPHP, entities in Famix-PHP-Entities).

Purpose: a first, simple model of PHP code — namespaces, classes, interfaces, traits, enums, methods, functions, properties, variables — with the dependencies between them (inheritance, implementation, trait usage, imports, invocations, accesses, references, typings).

Collaborators: FamixMetamodelBuilder (through the `builder` I inherit) builds the classes from the definitions below; the Famix traits (FamixT*) bring most of the structure. The builder imports the FamixFile meta-model (#newBuilder) so that a model also holds files and folders.

Invariants (the choices of the meta-model):
- Famix-PHP-Entities is generated from me: change me and regenerate, never edit the entities by hand.
- A Namespace is a package: it contains types (TPackageable), functions and global variables.
- PHP constants are not an entity of their own: a class constant is an Attribute, a global constant a GlobalVariable, both with isConstant = true (trait TCanBeConstant).
- Static members are class-side (TCanBeClassSide).
- Closures and arrow functions are Functions named {closure} (the name PHP gives them), owned by the method or function that defines them (TWithFunctions); a closure outside any behaviour belongs to its namespace.
- $this, self, static and parent are ImplicitVariables.

Main API: `FamixPHPGenerator generate` regenerates the entities; `FamixPHPGenerator resetMetamodel` before, when an entity is removed or renamed.
"
Class {
	#name : 'FamixPHPGenerator',
	#superclass : 'FamixBasicInfrastructureGenerator',
	#instVars : [
		'access',
		'attribute',
		'class',
		'entityTyping',
		'enum',
		'enumValue',
		'function',
		'globalVariable',
		'implementation',
		'implicitVariable',
		'import',
		'indexedFileAnchor',
		'inheritance',
		'interface',
		'invocation',
		'localVariable',
		'method',
		'namespace',
		'parameter',
		'primitiveType',
		'reference',
		'tCanBeConstant',
		'trait',
		'traitUsage',
		'type',
		'unknownVariable',
		'variable'
	],
	#category : 'Famix-PHP-Generator',
	#package : 'Famix-PHP-Generator'
}

{ #category : 'accessing' }
FamixPHPGenerator class >> packageName [

	^ #'Famix-PHP-Entities'
]

{ #category : 'accessing' }
FamixPHPGenerator class >> prefix [

	^ #FamixPHP
]

{ #category : 'definition' }
FamixPHPGenerator >> defineClasses [

	super defineClasses.

	namespace := builder newClassNamed: #Namespace.

	type := builder newAbstractClassNamed: #Type.
	class := builder newClassNamed: #Class.
	interface := builder newClassNamed: #Interface.
	interface withTesting.
	trait := builder newClassNamed: #Trait.
	enum := builder newClassNamed: #Enum.
	primitiveType := builder newClassNamed: #PrimitiveType.
	primitiveType withTesting.

	method := builder newClassNamed: #Method.
	function := builder newClassNamed: #Function.

	variable := builder newAbstractClassNamed: #Variable.
	attribute := builder newClassNamed: #Attribute.
	enumValue := builder newClassNamed: #EnumValue.
	globalVariable := builder newClassNamed: #GlobalVariable.
	parameter := builder newClassNamed: #Parameter.
	localVariable := builder newClassNamed: #LocalVariable.
	implicitVariable := builder newClassNamed: #ImplicitVariable.
	unknownVariable := builder newClassNamed: #UnknownVariable.

	access := builder newClassNamed: #Access.
	entityTyping := builder newClassNamed: #EntityTyping.
	implementation := builder newClassNamed: #Implementation.
	import := builder newClassNamed: #Import.
	inheritance := builder newClassNamed: #Inheritance.
	invocation := builder newClassNamed: #Invocation.
	reference := builder newClassNamed: #Reference.
	traitUsage := builder newClassNamed: #TraitUsage.

	indexedFileAnchor := builder newClassNamed: #IndexedFileAnchor
]

{ #category : 'definition' }
FamixPHPGenerator >> defineHierarchy [

	super defineHierarchy.

	namedEntity --|> sourcedEntity.

	indexedFileAnchor --|> sourceAnchor.
	indexedFileAnchor --|> #TIndexedFileNavigation.

	"Namespaces"
	namespace --|> namedEntity.
	namespace --|> #TPackage.
	namespace --|> #TPackageable.
	namespace --|> #TWithTypes.
	namespace --|> #TWithFunctions.
	namespace --|> #TWithGlobalVariables.
	namespace --|> #TWithTraits.
	namespace --|> #TWithImports.
	namespace --|> #TImportable.

	"Types"
	type --|> namedEntity.
	type --|> #TType.
	type --|> #TPackageable.
	type --|> #TWithMethods.
	type --|> #TWithComments.
	type --|> #TImportable.
	type --|> #TInvocationsReceiver.

	class --|> type.
	class --|> #TClass.
	class --|> #TCanBeAbstract.
	class --|> #TCanBeFinal.
	class --|> #TCanImplement.
	class --|> #TTraitUser.

	interface --|> type.
	interface --|> #TWithAttributes.
	interface --|> #TWithInheritances.
	interface --|> #TImplementable.

	trait --|> type.
	trait --|> #TTrait.
	trait --|> #TWithAttributes.
	trait --|> #TTraitUser.

	enum --|> type.
	enum --|> #TEnum.
	enum --|> #TWithAttributes.
	enum --|> #TCanImplement.
	enum --|> #TTraitUser.

	primitiveType --|> type.
	primitiveType --|> #TPrimitiveType.

	"Behaviours. Methods and functions hold the closures and arrow functions they define; a closure has its own $this (an implicit variable)"
	method --|> namedEntity.
	method --|> #TMethod.
	method --|> #THasKind.
	method --|> #THasVisibility.
	method --|> #TCanBeAbstract.
	method --|> #TCanBeFinal.
	method --|> #TCanBeClassSide.
	method --|> #TWithComments.
	method --|> #TWithFunctions.

	function --|> namedEntity.
	function --|> #TFunction.
	function --|> #TWithComments.
	function --|> #TImportable.
	function --|> #TWithFunctions.
	function --|> #TWithImplicitVariables.

	"Variables"
	variable --|> namedEntity.
	variable --|> #TInvocationsReceiver.

	attribute --|> variable.
	attribute --|> #TAttribute.
	attribute --|> #THasVisibility.
	attribute --|> #TCanBeClassSide.
	attribute --|> #TWithComments.
	attribute --|> tCanBeConstant.

	enumValue --|> variable.
	enumValue --|> #TEnumValue.
	enumValue --|> #TWithComments.

	globalVariable --|> variable.
	globalVariable --|> #TGlobalVariable.
	globalVariable --|> #TWithComments.
	globalVariable --|> #TImportable.
	globalVariable --|> tCanBeConstant.

	parameter --|> variable.
	parameter --|> #TParameter.

	localVariable --|> variable.
	localVariable --|> #TLocalVariable.

	implicitVariable --|> variable.
	implicitVariable --|> #TImplicitVariable.

	unknownVariable --|> variable.
	unknownVariable --|> #TUnknownVariable.

	"Associations"
	access --|> #TAccess.
	entityTyping --|> #TEntityTyping.
	implementation --|> #TImplementation.
	import --|> #TImport.
	inheritance --|> #TInheritance.
	invocation --|> #TInvocation.
	reference --|> #TReference.
	traitUsage --|> #TTraitUsage
]

{ #category : 'definition' }
FamixPHPGenerator >> defineProperties [

	super defineProperties.

	(tCanBeConstant property: #isConstant type: #Boolean defaultValue: false)
		comment: 'True if the variable is a constant (declared with const or define).'
]

{ #category : 'definition' }
FamixPHPGenerator >> defineTraits [

	super defineTraits.

	tCanBeConstant := builder newTraitNamed: #TCanBeConstant.
	tCanBeConstant comment: 'I describe a variable that can be a PHP constant: a class constant (const X = 1; in a class, interface, trait or enum) or a global constant (const X = 1; in a namespace, or define(''X'', 1)).'
]

{ #category : 'definition' }
FamixPHPGenerator >> newBuilder [

	^ super newBuilder
		  withFileImport;
		  yourself
]
