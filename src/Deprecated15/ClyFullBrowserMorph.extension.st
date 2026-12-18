Extension { #name : 'ClyFullBrowserMorph' }

{ #category : '*Deprecated15' }
ClyFullBrowserMorph >> isPackagePartOfSelection: aPackage [

	self deprecated: 'Decorations ask the context of their row: use itemContext browserSelection includesPackage: instead' in: #Pharo15.
	(packageView selection isBasedOnItemType: Project) ifTrue: [
		self projectSelection actualObjects
			detect: [ :project | project includesPackage: aPackage ]
			ifFound: [ ^ true ] ].

	^ self isPackageSelected: aPackage
]
