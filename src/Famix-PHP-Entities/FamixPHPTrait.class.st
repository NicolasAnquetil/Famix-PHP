"
## Relations
======================

### Parents
| Relation | Origin | Opposite | Type | Comment |
|---|
| `traitOwner` | `FamixTTrait` | `traits` | `FamixTWithTraits` | |

### Children
| Relation | Origin | Opposite | Type | Comment |
|---|
| `attributes` | `FamixTWithAttributes` | `parentType` | `FamixTAttribute` | List of attributes declared by this type.|

### Outgoing dependencies
| Relation | Origin | Opposite | Type | Comment |
|---|
| `incomingTraitUsages` | `FamixTTrait` | `trait` | `FamixTTraitUsage` | |

### Incoming dependencies
| Relation | Origin | Opposite | Type | Comment |
|---|
| `traitUsages` | `FamixTTraitUser` | `user` | `FamixTTraitUsage` | |



"
Class {
	#name : 'FamixPHPTrait',
	#superclass : 'FamixPHPType',
	#traits : 'FamixTTrait + FamixTTraitUser + FamixTWithAttributes',
	#classTraits : 'FamixTTrait classTrait + FamixTTraitUser classTrait + FamixTWithAttributes classTrait',
	#category : 'Famix-PHP-Entities-Entities',
	#package : 'Famix-PHP-Entities',
	#tag : 'Entities'
}

{ #category : 'meta' }
FamixPHPTrait class >> annotation [

	<ignoreForCoverage>
	<FMClass: #Trait super: #FamixPHPType>
	<package: #'Famix-PHP-Entities'>
	<generated>
]
