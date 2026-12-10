"
## Relations
======================

### Parents
| Relation | Origin | Opposite | Type | Comment |
|---|
| `parentScope` | `FamixTGlobalVariable` | `globalVariables` | `FamixTWithGlobalVariables` | Scope declaring the global variable. belongsTo implementation|

### Children
| Relation | Origin | Opposite | Type | Comment |
|---|
| `comments` | `FamixTWithComments` | `commentedEntity` | `FamixTComment` | List of comments for the entity|

### Outgoing dependencies
| Relation | Origin | Opposite | Type | Comment |
|---|
| `typing` | `FamixTTypedEntity` | `typedEntity` | `FamixTEntityTyping` | Association linking this entity to its declared type.|

### Incoming dependencies
| Relation | Origin | Opposite | Type | Comment |
|---|
| `incomingAccesses` | `FamixTAccessible` | `candidates` | `FamixTAccess` | All Famix accesses pointing to this structural entity|
| `incomingImports` | `FamixTImportable` | `importedEntity` | `FamixTImport` | List of imports of this entity|

### Other
| Relation | Origin | Opposite | Type | Comment |
|---|
| `sourceAnchor` | `FamixTSourceEntity` | `element` | `FamixTSourceAnchor` | SourceAnchor entity linking to the original source code for this entity|


## Properties
======================

| Name | Type | Default value | Comment |
|---|
| `isConstant` | `Boolean` | false | True if the variable is a constant (declared with const or define).|
| `isStub` | `Boolean` | false | Flag true if the entity attributes are incomplete, either because the entity is missing or not imported.|
| `name` | `String` | nil | Basic name of the entity, not full reference.|

"
Class {
	#name : 'FamixPHPGlobalVariable',
	#superclass : 'FamixPHPVariable',
	#traits : 'FamixPHPTCanBeConstant + FamixTGlobalVariable + FamixTImportable + FamixTWithComments',
	#classTraits : 'FamixPHPTCanBeConstant classTrait + FamixTGlobalVariable classTrait + FamixTImportable classTrait + FamixTWithComments classTrait',
	#category : 'Famix-PHP-Entities-Entities',
	#package : 'Famix-PHP-Entities',
	#tag : 'Entities'
}

{ #category : 'meta' }
FamixPHPGlobalVariable class >> annotation [

	<ignoreForCoverage>
	<FMClass: #GlobalVariable super: #FamixPHPVariable>
	<package: #'Famix-PHP-Entities'>
	<generated>
]
