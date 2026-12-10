"
## Relations
======================

### Parents
| Relation | Origin | Opposite | Type | Comment |
|---|
| `parentPackage` | `FamixTPackageable` | `childEntities` | `FamixTPackage` | Package containing the entity in the code structure (if applicable)|

### Children
| Relation | Origin | Opposite | Type | Comment |
|---|
| `childEntities` | `FamixTPackage` | `parentPackage` | `FamixTPackageable` | |
| `functions` | `FamixTWithFunctions` | `functionOwner` | `FamixTFunction` | Functions defined in the container, if any.|
| `globalVariables` | `FamixTWithGlobalVariables` | `parentScope` | `FamixTGlobalVariable` | Global variables defined in the scope, if any.|
| `traits` | `FamixTWithTraits` | `traitOwner` | `FamixTTrait` | |

### Outgoing dependencies
| Relation | Origin | Opposite | Type | Comment |
|---|
| `imports` | `FamixTWithImports` | `importingEntity` | `FamixTImport` | |

### Incoming dependencies
| Relation | Origin | Opposite | Type | Comment |
|---|
| `incomingImports` | `FamixTImportable` | `importedEntity` | `FamixTImport` | List of imports of this entity|

### Other
| Relation | Origin | Opposite | Type | Comment |
|---|
| `sourceAnchor` | `FamixTSourceEntity` | `element` | `FamixTSourceAnchor` | SourceAnchor entity linking to the original source code for this entity|


## Properties
======================

| Name | Type | Default value | Comment |
|---|
| `isStub` | `Boolean` | false | Flag true if the entity attributes are incomplete, either because the entity is missing or not imported.|
| `name` | `String` | nil | Basic name of the entity, not full reference.|

"
Class {
	#name : 'FamixPHPNamespace',
	#superclass : 'FamixPHPNamedEntity',
	#traits : 'FamixTImportable + FamixTPackage + FamixTPackageable + FamixTWithFunctions + FamixTWithGlobalVariables + FamixTWithImports + FamixTWithTraits',
	#classTraits : 'FamixTImportable classTrait + FamixTPackage classTrait + FamixTPackageable classTrait + FamixTWithFunctions classTrait + FamixTWithGlobalVariables classTrait + FamixTWithImports classTrait + FamixTWithTraits classTrait',
	#category : 'Famix-PHP-Entities-Entities',
	#package : 'Famix-PHP-Entities',
	#tag : 'Entities'
}

{ #category : 'meta' }
FamixPHPNamespace class >> annotation [

	<ignoreForCoverage>
	<FMClass: #Namespace super: #FamixPHPNamedEntity>
	<package: #'Famix-PHP-Entities'>
	<generated>
]
