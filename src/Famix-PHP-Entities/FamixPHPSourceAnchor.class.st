"
## Relations
======================

### Other
| Relation | Origin | Opposite | Type | Comment |
|---|
| `element` | `FamixTSourceAnchor` | `sourceAnchor` | `FamixTSourceEntity` | Enable the accessibility to the famix entity that this class is a source pointer for|



"
Class {
	#name : 'FamixPHPSourceAnchor',
	#superclass : 'FamixPHPEntity',
	#traits : 'FamixTSourceAnchor',
	#classTraits : 'FamixTSourceAnchor classTrait',
	#category : 'Famix-PHP-Entities-Entities',
	#package : 'Famix-PHP-Entities',
	#tag : 'Entities'
}

{ #category : 'meta' }
FamixPHPSourceAnchor class >> annotation [

	<ignoreForCoverage>
	<FMClass: #SourceAnchor super: #FamixPHPEntity>
	<package: #'Famix-PHP-Entities'>
	<generated>
	<abstract>
]

{ #category : 'testing' }
FamixPHPSourceAnchor class >> isAbstract [

	<ignoreForCoverage>
	<generated>
	^ self == FamixPHPSourceAnchor
]
