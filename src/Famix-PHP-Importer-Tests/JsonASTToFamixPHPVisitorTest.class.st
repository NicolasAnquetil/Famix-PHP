"
I test JsonASTToFamixPHPVisitor: each test imports a small PHP source through FamixPHPImporter (the real PHP parser: needs `php` and nikic/php-parser) and checks the Famix entities created.

Main API for tests: `#import:` imports one PHP source (without its `<?php` line) into `model`; `#entityNamed:ofType:` finds one entity in it.
"
Class {
	#name : 'JsonASTToFamixPHPVisitorTest',
	#superclass : 'TestCase',
	#instVars : [
		'workFolder',
		'importer',
		'model'
	],
	#category : 'Famix-PHP-Importer-Tests',
	#package : 'Famix-PHP-Importer-Tests'
}

{ #category : 'helpers' }
JsonASTToFamixPHPVisitorTest >> entityNamed: aName ofType: aFamixClass [

	^ (model allWithType: aFamixClass) detect: [ :entity | entity name = aName ]
]

{ #category : 'helpers' }
JsonASTToFamixPHPVisitorTest >> import: phpSource [

	workFolder / 'project' / 'test.php' writeStreamDo: [ :stream | stream << '<?php' << String lf << phpSource ].
	importer := FamixPHPImporter new
		            sourceFolder: workFolder / 'project';
		            tempJsonFolder: workFolder / 'json';
		            yourself.
	model := importer import.
	self deny: importer hasErrors
]

{ #category : 'running' }
JsonASTToFamixPHPVisitorTest >> setUp [

	super setUp.
	workFolder := (FileLocator temp / ('JsonASTToFamixPHPVisitorTest-' , UUID new asString)) asFileReference.
	(workFolder / 'project') ensureCreateDirectory
]

{ #category : 'running' }
JsonASTToFamixPHPVisitorTest >> tearDown [

	workFolder deleteAll.
	super tearDown
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testAttributes [

	| class count kind |
	self import: 'class User {
  const KIND = 1;
  private static $count = 0;
  protected $name, $age;
}'.
	class := self entityNamed: 'User' ofType: FamixPHPClass.
	self
		assertCollection: (class attributes collect: [ :attribute | attribute name ])
		hasSameElements: #( 'KIND' 'count' 'name' 'age' ).
	count := self entityNamed: 'count' ofType: FamixPHPAttribute.
	self assert: count isClassSide.
	self assert: count visibility equals: #private.
	self deny: count isConstant.
	kind := self entityNamed: 'KIND' ofType: FamixPHPAttribute.
	self assert: kind isConstant.
	self assert: kind isClassSide.
	self assert: (self entityNamed: 'age' ofType: FamixPHPAttribute) visibility equals: #protected
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testClass [

	| class |
	self import: 'abstract class User {}
final class Admin {}'.
	class := self entityNamed: 'User' ofType: FamixPHPClass.
	self assert: class isAbstract.
	self deny: class isFinal.
	self assert: (self entityNamed: 'Admin' ofType: FamixPHPClass) isFinal.
	self assert: class parentPackage equals: nil
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testClosureIsSkipped [

	self import: 'function helper() { $f = function ($y) { $z = $y; }; }'.
	self
		assertCollection: ((self entityNamed: 'helper' ofType: FamixPHPFunction) localVariables collect: [ :variable | variable name ])
		hasSameElements: #( 'f' ).
	self assertEmpty: (model allWithType: FamixPHPParameter)
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testConstructorPromotion [

	self import: 'class User { public function __construct(private string $email, $name) {} }'.
	self
		assertCollection: ((self entityNamed: 'User' ofType: FamixPHPClass) attributes collect: [ :attribute | attribute name ])
		hasSameElements: #( 'email' ).
	self assert: (self entityNamed: '__construct' ofType: FamixPHPMethod) parameters size equals: 2
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testFunctionAndGlobalConstant [

	| namespace |
	self import: 'namespace App; const VERSION = 2; function helper($x) {}'.
	namespace := self entityNamed: 'App' ofType: FamixPHPNamespace.
	self assert: (self entityNamed: 'helper' ofType: FamixPHPFunction) functionOwner equals: namespace.
	self assert: (self entityNamed: 'VERSION' ofType: FamixPHPGlobalVariable) isConstant.
	self assert: (self entityNamed: 'VERSION' ofType: FamixPHPGlobalVariable) parentScope equals: namespace
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testInterfaceTraitEnum [

	| enum |
	self import: 'interface HasName {}
trait Named {}
enum Suit { case Hearts; case Spades; }'.
	self assert: (self entityNamed: 'HasName' ofType: FamixPHPInterface) isInterface.
	self assert: (model allWithType: FamixPHPTrait) anyOne name equals: 'Named'.
	enum := self entityNamed: 'Suit' ofType: FamixPHPEnum.
	self assertCollection: (enum enumValues collect: [ :value | value name ]) hasSameElements: #( 'Hearts' 'Spades' )
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testMethods [

	| class constructor count |
	self import: 'abstract class User {
  public function __construct($name, $age) {}
  abstract protected function label();
  private static function count() {}
}'.
	class := self entityNamed: 'User' ofType: FamixPHPClass.
	self assert: class methods size equals: 3.
	constructor := self entityNamed: '__construct' ofType: FamixPHPMethod.
	self assert: constructor kind equals: #constructor.
	self assert: constructor signature equals: '__construct($name, $age)'.
	self assert: constructor visibility equals: #public.
	self assert: (self entityNamed: 'label' ofType: FamixPHPMethod) isAbstract.
	self assert: (self entityNamed: 'label' ofType: FamixPHPMethod) visibility equals: #protected.
	count := self entityNamed: 'count' ofType: FamixPHPMethod.
	self assert: count isClassSide.
	self assert: count visibility equals: #private.
	self assert: count parentType equals: class
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testNamespaceSharedByFiles [

	workFolder / 'project' / 'other.php' writeStreamDo: [ :stream | stream << '<?php namespace App; class Other {}' ].
	self import: 'namespace App; class User {}'.
	self assert: (model allWithType: FamixPHPNamespace) size equals: 1.
	self assert: (self entityNamed: 'App' ofType: FamixPHPNamespace) childEntities size equals: 2
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testNamespaces [

	| namespace |
	self import: 'namespace App\Model; class User {}'.
	namespace := self entityNamed: 'Model' ofType: FamixPHPNamespace.
	self assert: namespace parentPackage equals: (self entityNamed: 'App' ofType: FamixPHPNamespace).
	self assert: (self entityNamed: 'User' ofType: FamixPHPClass) parentPackage equals: namespace.
	self assert: (self entityNamed: 'User' ofType: FamixPHPClass) typeContainer equals: namespace.
	self assertCollection: namespace types hasSameElements: { (self entityNamed: 'User' ofType: FamixPHPClass) }
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testQualifiedMooseNames [

	self import: 'namespace App\Model;
class User { public $name; function label($x) {} }
interface HasName {}
trait Named {}
enum Suit {}
function helper() {}'.
	self assert: (self entityNamed: 'Model' ofType: FamixPHPNamespace) mooseName equals: 'App.Model'.
	self assert: (self entityNamed: 'User' ofType: FamixPHPClass) mooseName equals: 'App.Model.User'.
	self assert: (self entityNamed: 'HasName' ofType: FamixPHPInterface) mooseName equals: 'App.Model.HasName'.
	self assert: (self entityNamed: 'Named' ofType: FamixPHPTrait) mooseName equals: 'App.Model.Named'.
	self assert: (self entityNamed: 'Suit' ofType: FamixPHPEnum) mooseName equals: 'App.Model.Suit'.
	self assert: (self entityNamed: 'label' ofType: FamixPHPMethod) mooseName equals: 'App.Model.User.label($x)'.
	self assert: (self entityNamed: 'name' ofType: FamixPHPAttribute) mooseName equals: 'App.Model.User.name'.
	self assert: (self entityNamed: 'helper' ofType: FamixPHPFunction) mooseName equals: 'App.Model.helper()'
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testSameNameInTwoNamespaces [

	workFolder / 'project' / 'other.php' writeStreamDo: [ :stream | stream << '<?php namespace Admin; class User {}' ].
	self import: 'namespace App; class User {}'.
	self
		assertCollection: ((model allWithType: FamixPHPClass) collect: [ :class | class mooseName ])
		hasSameElements: #( 'App.User' 'Admin.User' )
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testSourceAnchorsAndComments [

	| class |
	self import: '/** A user */
class User {}'.
	class := self entityNamed: 'User' ofType: FamixPHPClass.
	self assert: class sourceAnchor fileName equals: 'test.php'.
	self assert: class sourceText equals: 'class User {}'.
	self assert: class comments size equals: 1.
	self assert: class comments anyOne sourceAnchor sourceText equals: '/** A user */'
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testThisIsAnImplicitVariable [

	| method |
	self import: 'class User { function name() { return $this->name . $this->first; } }'.
	method := self entityNamed: 'name' ofType: FamixPHPMethod.
	self assert: method implicitVariables size equals: 1.
	self assertEmpty: method localVariables
]

{ #category : 'tests' }
JsonASTToFamixPHPVisitorTest >> testVariables [

	| helper |
	self import: 'function helper($x) {
  $total = 0;
  foreach ($x as $item) { $total = $total + $item; }
  global $config;
  $config = $total;
}
$top = 1;'.
	helper := self entityNamed: 'helper' ofType: FamixPHPFunction.
	self assertCollection: (helper parameters collect: [ :parameter | parameter name ]) hasSameElements: #( 'x' ).
	self assertCollection: (helper localVariables collect: [ :variable | variable name ]) hasSameElements: #( 'total' 'item' ).
	self
		assertCollection: ((model allWithType: FamixPHPGlobalVariable) collect: [ :variable | variable name ])
		hasSameElements: #( 'config' 'top' )
]
