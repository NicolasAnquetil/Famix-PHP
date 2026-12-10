"
This trait is used by Famix models.
It provides an API for creating entities and adding them to the model.


"
Trait {
	#name : 'FamixPHPTEntityCreator',
	#category : 'Famix-PHP-Entities-Model',
	#package : 'Famix-PHP-Entities',
	#tag : 'Model'
}

{ #category : 'meta' }
FamixPHPTEntityCreator classSide >> annotation [

	<ignoreForCoverage>
	<FMClass: #TEntityCreator super: #Object>
	<package: #'Famix-PHP-Entities'>
	<generated>
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newAccess [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPAccess new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newAttribute [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPAttribute new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newAttributeNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPAttribute named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newClass [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPClass new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newClassNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPClass named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newComment [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPComment new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newEntityTyping [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPEntityTyping new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newEnum [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPEnum new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newEnumNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPEnum named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newEnumValue [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPEnumValue new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newEnumValueNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPEnumValue named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newFunction [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPFunction new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newFunctionNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPFunction named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newGlobalVariable [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPGlobalVariable new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newGlobalVariableNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPGlobalVariable named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newImplementation [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPImplementation new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newImplicitVariable [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPImplicitVariable new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newImplicitVariableNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPImplicitVariable named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newImport [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPImport new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newIndexedFileAnchor [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPIndexedFileAnchor new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newInheritance [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPInheritance new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newInterface [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPInterface new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newInterfaceNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPInterface named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newInvocation [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPInvocation new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newLocalVariable [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPLocalVariable new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newLocalVariableNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPLocalVariable named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newMethod [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPMethod new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newMethodNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPMethod named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newNamespace [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPNamespace new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newNamespaceNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPNamespace named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newParameter [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPParameter new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newParameterNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPParameter named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newPrimitiveType [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPPrimitiveType new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newPrimitiveTypeNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPPrimitiveType named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newReference [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPReference new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newSourceLanguage [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPSourceLanguage new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newSourceTextAnchor [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPSourceTextAnchor new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newTrait [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPTrait new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newTraitNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPTrait named: aName)
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newTraitUsage [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPTraitUsage new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newUnknownVariable [

	<ignoreForCoverage>
	<generated>
	^ self add: FamixPHPUnknownVariable new
]

{ #category : 'entity creation' }
FamixPHPTEntityCreator >> newUnknownVariableNamed: aName [

	<ignoreForCoverage>
	<generated>
	^ self add: (FamixPHPUnknownVariable named: aName)
]
