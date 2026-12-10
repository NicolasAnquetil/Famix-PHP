"
This class is used to choose the entities to be imported when loading a model from file.
It is used by `MiImportingContextPresenter` in a `MiImportModelFromFileDialog` to import a FamixPHPModel.


"
Class {
	#name : 'FamixPHPImportingContext',
	#superclass : 'FamixImportingContext',
	#category : 'Famix-PHP-Entities-Import',
	#package : 'Famix-PHP-Entities',
	#tag : 'Import'
}

{ #category : 'accessing' }
FamixPHPImportingContext class >> importedMetamodel [

	<ignoreForCoverage>
	<generated>
	^ FamixPHPModel metamodel
]

{ #category : 'importing' }
FamixPHPImportingContext >> importAccess [

	<ignoreForCoverage>
	<generated>
	^ self importAssociation: (self class fm3ClassNamed: #Access)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importAttribute [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #Attribute)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importClass [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #Class)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importComment [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #Comment)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importEntityTyping [

	<ignoreForCoverage>
	<generated>
	^ self importAssociation: (self class fm3ClassNamed: #EntityTyping)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importEnum [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #Enum)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importEnumValue [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #EnumValue)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importFunction [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #Function)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importGlobalVariable [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #GlobalVariable)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importImplementation [

	<ignoreForCoverage>
	<generated>
	^ self importAssociation: (self class fm3ClassNamed: #Implementation)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importImplicitVariable [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #ImplicitVariable)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importImport [

	<ignoreForCoverage>
	<generated>
	^ self importAssociation: (self class fm3ClassNamed: #Import)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importIndexedFileAnchor [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #IndexedFileAnchor)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importInheritance [

	<ignoreForCoverage>
	<generated>
	^ self importAssociation: (self class fm3ClassNamed: #Inheritance)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importInterface [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #Interface)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importInvocation [

	<ignoreForCoverage>
	<generated>
	^ self importAssociation: (self class fm3ClassNamed: #Invocation)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importLocalVariable [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #LocalVariable)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importMethod [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #Method)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importNamespace [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #Namespace)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importParameter [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #Parameter)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importPrimitiveType [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #PrimitiveType)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importReference [

	<ignoreForCoverage>
	<generated>
	^ self importAssociation: (self class fm3ClassNamed: #Reference)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importSourceLanguage [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #SourceLanguage)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importSourceTextAnchor [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #SourceTextAnchor)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importTrait [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #Trait)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importTraitUsage [

	<ignoreForCoverage>
	<generated>
	^ self importAssociation: (self class fm3ClassNamed: #TraitUsage)
]

{ #category : 'importing' }
FamixPHPImportingContext >> importUnknownVariable [

	<ignoreForCoverage>
	<generated>
	^ self importConcreteEntity: (self class fm3ClassNamed: #UnknownVariable)
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportAccess [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Access
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportAttribute [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Attribute
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportClass [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Class
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportComment [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Comment
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportEntityTyping [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #EntityTyping
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportEnum [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Enum
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportEnumValue [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #EnumValue
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportFunction [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Function
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportGlobalVariable [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #GlobalVariable
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportImplementation [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Implementation
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportImplicitVariable [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #ImplicitVariable
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportImport [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Import
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportIndexedFileAnchor [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #IndexedFileAnchor
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportInheritance [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Inheritance
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportInterface [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Interface
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportInvocation [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Invocation
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportLocalVariable [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #LocalVariable
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportMethod [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Method
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportNamespace [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Namespace
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportParameter [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Parameter
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportPrimitiveType [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #PrimitiveType
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportReference [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Reference
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportSourceLanguage [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #SourceLanguage
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportSourceTextAnchor [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #SourceTextAnchor
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportTrait [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #Trait
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportTraitUsage [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #TraitUsage
]

{ #category : 'testing' }
FamixPHPImportingContext >> shouldImportUnknownVariable [

	<ignoreForCoverage>
	<generated>
	^ self shouldImport: #UnknownVariable
]
