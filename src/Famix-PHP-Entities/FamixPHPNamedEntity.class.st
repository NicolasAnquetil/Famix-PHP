"
## Properties
======================

| Name | Type | Default value | Comment |
|---|
| `name` | `String` | nil | Basic name of the entity, not full reference.|

"
Class {
	#name : 'FamixPHPNamedEntity',
	#superclass : 'FamixPHPSourcedEntity',
	#traits : 'FamixTNamedEntity',
	#classTraits : 'FamixTNamedEntity classTrait',
	#category : 'Famix-PHP-Entities-Entities',
	#package : 'Famix-PHP-Entities',
	#tag : 'Entities'
}

{ #category : 'meta' }
FamixPHPNamedEntity class >> annotation [

	<ignoreForCoverage>
	<FMClass: #NamedEntity super: #FamixPHPSourcedEntity>
	<package: #'Famix-PHP-Entities'>
	<generated>
	<abstract>
]

{ #category : 'testing' }
FamixPHPNamedEntity class >> isAbstract [

	<ignoreForCoverage>
	<generated>
	^ self == FamixPHPNamedEntity
]

{ #category : 'testing' }
FamixPHPNamedEntity >> isNamedEntity [

	<ignoreForCoverage>
	<generated>
	^ true
]
