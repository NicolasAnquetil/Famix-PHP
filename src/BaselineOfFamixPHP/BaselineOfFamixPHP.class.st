"
I load the Famix-PHP repository: the Famix meta-model of PHP. The importer that builds models of it is in Moose-PHP (BaselineOfMoosePHP), which depends on me.

Collaborators: Metacello; BaselineOfFamix (moosetechnology/Famix), loaded only when the image has no Famix (a Moose image already has it): groups Core and Minimal for the entities, Basic for the generator.

Invariants:
- Famix is a dependency only in an image without BaselineOfFamix (attribute #NeedsFamix, see #customProjectAttributes).
- the default group does not load the generator: it is only needed to change the meta-model.

Groups:
- default, core: Famix-PHP-Entities
- all: core and Famix-PHP-Generator (FamixPHPGenerator, to regenerate the entities)

Main API:
```st
Metacello new
	baseline: 'FamixPHP';
	repository: 'github://NicolasAnquetil/Famix-PHP:master/src';
	load.
```
"
Class {
	#name : 'BaselineOfFamixPHP',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfFamixPHP',
	#package : 'BaselineOfFamixPHP'
}

{ #category : 'baselines' }
BaselineOfFamixPHP >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec for: #NeedsFamix do: [ self famix: spec ].
			self definePackages: spec.
			self defineGroups: spec ]
]

{ #category : 'accessing' }
BaselineOfFamixPHP >> customProjectAttributes [
	"Famix is loaded only in an image that does not have it"

	'BaselineOfFamix' asPackageIfAbsent: [ ^ #( #NeedsFamix ) ].
	^ #(  )
]

{ #category : 'baselines' }
BaselineOfFamixPHP >> defineGroups: spec [

	spec
		group: 'default' with: #( 'core' );
		group: 'core' with: #( 'Famix-PHP-Entities' );
		group: 'all' with: #( 'core' 'Famix-PHP-Generator' )
]

{ #category : 'baselines' }
BaselineOfFamixPHP >> definePackages: spec [

	spec
		package: 'Famix-PHP-Entities';
		package: 'Famix-PHP-Generator'.
	spec for: #NeedsFamix do: [
			spec
				package: 'Famix-PHP-Entities' with: [ spec requires: #( 'Famix' ) ];
				package: 'Famix-PHP-Generator' with: [ spec requires: #( 'Famix' ) ] ]
]

{ #category : 'baselines' }
BaselineOfFamixPHP >> famix: spec [
	"Core holds the Famix traits, Minimal Moose-Core (MooseModel, MooseEntity), Basic the meta-model builder"

	spec baseline: 'Famix' with: [
			spec
				loads: #( 'Core' 'Minimal' 'Basic' );
				repository: 'github://moosetechnology/Famix' ]
]
