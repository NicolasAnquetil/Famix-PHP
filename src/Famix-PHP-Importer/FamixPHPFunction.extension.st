Extension { #name : 'FamixPHPFunction' }

{ #category : '*Famix-PHP-Importer' }
FamixPHPFunction >> declaredIn: aNamespace [
	"Places the receiver in aNamespace (nil: the global namespace)"

	self functionOwner: aNamespace
]
