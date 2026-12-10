"
## Relations
======================

### Association source
| Relation | Origin | Opposite | Type | Comment |
|---|
| `trait` | `FamixTTraitUsage` | `incomingTraitUsages` | `FamixTTrait` | |

### Association target
| Relation | Origin | Opposite | Type | Comment |
|---|
| `user` | `FamixTTraitUsage` | `traitUsages` | `FamixTTraitUser` | |

### Other
| Relation | Origin | Opposite | Type | Comment |
|---|
| `next` | `FamixTAssociation` | `previous` | `FamixTAssociation` | Next association in an ordered collection of associations. Currently not supported by the Moose importer|
| `previous` | `FamixTAssociation` | `next` | `FamixTAssociation` | Previous association in an ordered collection of associations. Currently not supported by the Moose importer|
| `sourceAnchor` | `FamixTSourceEntity` | `element` | `FamixTSourceAnchor` | SourceAnchor entity linking to the original source code for this entity|



"
Class {
	#name : 'FamixPHPTraitUsage',
	#superclass : 'FamixPHPEntity',
	#traits : 'FamixTTraitUsage',
	#classTraits : 'FamixTTraitUsage classTrait',
	#category : 'Famix-PHP-Entities-Entities',
	#package : 'Famix-PHP-Entities',
	#tag : 'Entities'
}

{ #category : 'meta' }
FamixPHPTraitUsage class >> annotation [

	<ignoreForCoverage>
	<FMClass: #TraitUsage super: #FamixPHPEntity>
	<package: #'Famix-PHP-Entities'>
	<generated>
]
