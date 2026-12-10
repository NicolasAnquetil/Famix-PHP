"
## Relations
======================

### Other
| Relation | Origin | Opposite | Type | Comment |
|---|
| `receivingInvocations` | `FamixTInvocationsReceiver` | `receiver` | `FamixTInvocation` | List of invocations performed on this entity (considered as the receiver)|



"
Class {
	#name : 'FamixPHPVariable',
	#superclass : 'FamixPHPNamedEntity',
	#traits : 'FamixTInvocationsReceiver',
	#classTraits : 'FamixTInvocationsReceiver classTrait',
	#category : 'Famix-PHP-Entities-Entities',
	#package : 'Famix-PHP-Entities',
	#tag : 'Entities'
}

{ #category : 'meta' }
FamixPHPVariable class >> annotation [

	<ignoreForCoverage>
	<FMClass: #Variable super: #FamixPHPNamedEntity>
	<package: #'Famix-PHP-Entities'>
	<generated>
	<abstract>
]

{ #category : 'testing' }
FamixPHPVariable class >> isAbstract [

	<ignoreForCoverage>
	<generated>
	^ self == FamixPHPVariable
]
