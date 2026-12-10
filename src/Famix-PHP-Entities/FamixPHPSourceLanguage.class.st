"
## Relations
======================

### Other
| Relation | Origin | Opposite | Type | Comment |
|---|
| `sourcedEntities` | `FamixTSourceLanguage` | `declaredSourceLanguage` | `FamixTWithSourceLanguages` | References to the entities saying explicitly that are written in this language.|



"
Class {
	#name : 'FamixPHPSourceLanguage',
	#superclass : 'FamixPHPEntity',
	#traits : 'FamixTSourceLanguage',
	#classTraits : 'FamixTSourceLanguage classTrait',
	#category : 'Famix-PHP-Entities-Entities',
	#package : 'Famix-PHP-Entities',
	#tag : 'Entities'
}

{ #category : 'meta' }
FamixPHPSourceLanguage class >> annotation [

	<ignoreForCoverage>
	<FMClass: #SourceLanguage super: #FamixPHPEntity>
	<package: #'Famix-PHP-Entities'>
	<generated>
]
