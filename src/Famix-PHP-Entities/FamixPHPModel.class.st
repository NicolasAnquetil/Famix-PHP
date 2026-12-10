Class {
	#name : 'FamixPHPModel',
	#superclass : 'MooseModel',
	#traits : 'FamixPHPTEntityCreator',
	#classTraits : 'FamixPHPTEntityCreator classTrait',
	#category : 'Famix-PHP-Entities-Model',
	#package : 'Famix-PHP-Entities',
	#tag : 'Model'
}

{ #category : 'accessing' }
FamixPHPModel class >> allSubmetamodelsPackagesNames [

	<ignoreForCoverage>
	<generated>
	^ #(#'Moose-Query' #'Famix-Traits')
]

{ #category : 'meta' }
FamixPHPModel class >> annotation [

	<ignoreForCoverage>
	<FMClass: #Model super: #MooseModel>
	<package: #'Famix-PHP-Entities'>
	<generated>
]

{ #category : 'testing' }
FamixPHPModel class >> canBeImportedFromFile [

	<ignoreForCoverage>
	<generated>
	^true
]

{ #category : 'accessing' }
FamixPHPModel class >> importingContextClass [

	<ignoreForCoverage>
	<generated>
	^ FamixPHPImportingContext
]
