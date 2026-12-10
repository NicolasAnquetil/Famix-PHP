# Symbol resolution for PHP — analysis

Status: analysis only, nothing implemented yet. To be revisited when the importer is built.

The FamixPHP importer needs a symbol resolver whatever the parser (tree-sitter, SmaCC or
nikic/PHP-Parser): none of them links a name to its declaration, except nikic's `NameResolver`,
which only does layer 1 below.

Overall: a resolver good enough for a Famix importer is medium-sized work. It only gets hard for
the precise target of calls on untyped objects.

## 1. Names — easy (a few days)

Two passes: first collect every declaration of every file, then resolve.

- `\A\B` (fully qualified): as is.
- `A\B` (qualified): if `A` is a `use` alias, replace it; otherwise prefix the current namespace.
- `B` (unqualified class name): the matching `use` import, otherwise the current namespace.
- Unqualified **function or constant** name: PHP tries the current namespace, then falls back to
  the global one. Statically: `Ns\strlen` if it exists, otherwise `\strlen`.
- `use function` and `use const` import functions and constants.
- Class, function and namespace names are case-insensitive; constants and variables are case-sensitive.

## 2. Static references — moderate (a few days)

`extends`, `implements`, trait `use`, type hints, `new X`, `X::m()`, `X::CONST`, `instanceof`,
`catch`: all resolved by layer 1.

Less trivial: the lookup behind `self::`, `parent::` and `static::` — the class, then its traits,
then the superclass chain. Trait conflict resolution (`insteadof`, `as`) can come later.

## 3. Variables — easy

- A variable's scope is the whole function (no block scope).
- `global $x`, `static $x`.
- Closures capture with `use ($x)`; arrow functions (`fn`) capture the outer scope by value automatically.
- `$this` is an implicit variable.

## 4. Calls on objects (`$obj->m()`) — the hard part

PHP is dynamically typed; levels of precision:

- **By name** (cheap): every method named `m` is a candidate of the invocation, as Famix does for
  Smalltalk and Python.
- **Local type inference** (one or two more weeks): declared types of parameters, properties and
  return values, `$x = new Foo`, PHPDoc (`@var`, `@param`, `@return`), `$this`. Modern PHP
  (7.4+) is typed enough for this to work well.
- **Out of reach statically**: magic methods (`__call`, `__get`), `$obj->$name()`, `new $class`,
  string callables, `call_user_func`, variable variables. They become candidates by name, or
  unknown entities.

## Other points

- **External code**: `vendor/` (Composer packages) and PHP's thousands of built-in functions and
  classes become stub entities, created on demand or taken from JetBrains' `phpstorm-stubs`.
- **Legacy PHP without namespaces**: what is visible depends on the `include`/`require` graph, and
  some functions are declared conditionally. First version: everything is global.

## Estimate

| Scope | Effort |
|---|---|
| Layers 1–3, plus candidates by name for `$obj->m()` | about 1–2 weeks |
| Plus type inference from declarations and PHPDoc | about 2 more weeks |
| PHPStan-level precision | not a reasonable goal |

## Existing infrastructure to check

TreeSitterFamixIntegration (moosetechnology) seems to include a generic symbol-resolution
framework (scopes, resolvable references) used by the Famix-Python importer. Not checked yet: if
it is there, it covers the plumbing and only the PHP rules above remain to write.
