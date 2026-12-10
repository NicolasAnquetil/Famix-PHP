"
## Relations
======================

### Other
| Relation | Origin | Opposite | Type | Comment |
|---|
| `sourceAnchor` | `FamixTSourceEntity` | `element` | `FamixTSourceAnchor` | SourceAnchor entity linking to the original source code for this entity|



"
Class {
	#name : 'FamixPHPSourcedEntity',
	#superclass : 'FamixPHPEntity',
	#traits : 'FamixTSourceEntity',
	#classTraits : 'FamixTSourceEntity classTrait',
	#category : 'Famix-PHP-Entities-Entities',
	#package : 'Famix-PHP-Entities',
	#tag : 'Entities'
}

{ #category : 'meta' }
FamixPHPSourcedEntity class >> annotation [

	<ignoreForCoverage>
	<FMClass: #SourcedEntity super: #FamixPHPEntity>
	<package: #'Famix-PHP-Entities'>
	<generated>
	<abstract>
]

{ #category : 'testing' }
FamixPHPSourcedEntity class >> isAbstract [

	<ignoreForCoverage>
	<generated>
	^ self == FamixPHPSourcedEntity
]
