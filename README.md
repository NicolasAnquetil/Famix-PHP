# Famix-PHP
The Famix meta-model of PHP, for [Moose](https://modularmoose.org).

The importer that builds models of PHP projects is in [Moose-PHP](https://github.com/NicolasAnquetil/Moose-PHP), which loads this repository.

## Installation

In a Moose image, evaluate in a Playground:

```st
Metacello new
	baseline: 'FamixPHP';
	repository: 'github://NicolasAnquetil/Famix-PHP:master/src';
	load.
```

To load the generator too (`FamixPHPGenerator`, to regenerate the entities), replace `load` with `load: #( 'all' )`.

In a plain Pharo image, the baseline also loads the parts of [Famix](https://github.com/moosetechnology/Famix) it needs.
