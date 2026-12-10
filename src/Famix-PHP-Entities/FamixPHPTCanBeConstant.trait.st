"
I describe a variable that can be a PHP constant: a class constant (const X = 1; in a class, interface, trait or enum) or a global constant (const X = 1; in a namespace, or define('X', 1)).

## Properties
======================

| Name | Type | Default value | Comment |
|---|
| `isConstant` | `Boolean` | false | True if the variable is a constant (declared with const or define).|

"
Trait {
	#name : 'FamixPHPTCanBeConstant',
	#instVars : [
		'#isConstant => FMProperty defaultValue: false'
	],
	#category : 'Famix-PHP-Entities-Traits',
	#package : 'Famix-PHP-Entities',
	#tag : 'Traits'
}

{ #category : 'meta' }
FamixPHPTCanBeConstant classSide >> annotation [

	<ignoreForCoverage>
	<FMClass: #TCanBeConstant super: #Object>
	<package: #'Famix-PHP-Entities'>
	<generated>
]

{ #category : 'accessing' }
FamixPHPTCanBeConstant >> isConstant [

	<FMProperty: #isConstant type: #Boolean defaultValue: false>
	<ignoreForCoverage>
	<generated>
	<FMComment: 'True if the variable is a constant (declared with const or define).'>
	^ isConstant ifNil: [ isConstant := false ]
]

{ #category : 'accessing' }
FamixPHPTCanBeConstant >> isConstant: anObject [
	<ignoreForCoverage>
	<generated>
	isConstant := anObject
]
