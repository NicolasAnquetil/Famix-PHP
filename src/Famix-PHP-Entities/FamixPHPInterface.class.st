"
## Relations
======================

### Children
| Relation | Origin | Opposite | Type | Comment |
|---|
| `attributes` | `FamixTWithAttributes` | `parentType` | `FamixTAttribute` | List of attributes declared by this type.|

### Outgoing dependencies
| Relation | Origin | Opposite | Type | Comment |
|---|
| `superInheritances` | `FamixTWithInheritances` | `subclass` | `FamixTInheritance` | Superinheritance relationships, i.e. known superclasses of this type.|

### Incoming dependencies
| Relation | Origin | Opposite | Type | Comment |
|---|
| `implementations` | `FamixTImplementable` | `interface` | `FamixTImplementation` | Implementation relationships.|
| `subInheritances` | `FamixTWithInheritances` | `superclass` | `FamixTInheritance` | Subinheritance relationships, i.e. known subclasses of this type.|



"
Class {
	#name : 'FamixPHPInterface',
	#superclass : 'FamixPHPType',
	#traits : 'FamixTImplementable + FamixTWithAttributes + FamixTWithInheritances',
	#classTraits : 'FamixTImplementable classTrait + FamixTWithAttributes classTrait + FamixTWithInheritances classTrait',
	#category : 'Famix-PHP-Entities-Entities',
	#package : 'Famix-PHP-Entities',
	#tag : 'Entities'
}

{ #category : 'meta' }
FamixPHPInterface class >> annotation [

	<ignoreForCoverage>
	<FMClass: #Interface super: #FamixPHPType>
	<package: #'Famix-PHP-Entities'>
	<generated>
]

{ #category : 'testing' }
FamixPHPInterface >> isInterface [

	<ignoreForCoverage>
	<generated>
	^ true
]
