Class {
	#name : 'ClyFullBrowserSelectionTest',
	#superclass : 'TestCase',
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'helpers' }
ClyFullBrowserSelectionTest >> selectionOfClasses: classes [

	| classItems |
	classItems := classes collect: [ :each | ClyClass convertToCalypsoBrowserItem: each ].
	^ ClyFullBrowserSelection packages: #() projects: #() classItems: classItems
]

{ #category : 'helpers' }
ClyFullBrowserSelectionTest >> selectionOfPackages: packages [

	^ ClyFullBrowserSelection packages: packages projects: #() classItems: #()
]

{ #category : 'tests' }
ClyFullBrowserSelectionTest >> testHasSeveralClassesWhenMoreThanOneIsSelected [
	| oneClass twoClasses |
	oneClass := self selectionOfClasses: { ClyClass1FromP1Mock }.
	twoClasses := self selectionOfClasses: { ClyClass1FromP1Mock. ClyClass2FromP1Mock }.
	self deny: oneClass hasSeveralClasses.
	self assert: twoClasses hasSeveralClasses
]

{ #category : 'tests' }
ClyFullBrowserSelectionTest >> testHasSeveralPackagesWhenMoreThanOneIsSelected [
	| onePackage twoPackages |
	onePackage := self selectionOfPackages: { ClyClass1FromP1Mock package }.
	twoPackages := self selectionOfPackages: { ClyClass1FromP1Mock package. ClySubclassMOfClass1FromP2Mock package }.
	self deny: onePackage hasSeveralPackages.
	self assert: twoPackages hasSeveralPackages
]

{ #category : 'tests' }
ClyFullBrowserSelectionTest >> testIncludesASelectedClass [
	| selection |
	selection := self selectionOfClasses: { ClyClass1FromP1Mock }.
	self assert: (selection includesClass: ClyClass1FromP1Mock).
	self deny: (selection includesClass: ClyClass2FromP1Mock)
]

{ #category : 'tests' }
ClyFullBrowserSelectionTest >> testIncludesASelectedPackage [
	| selection |
	selection := self selectionOfPackages: { ClyClass1FromP1Mock package }.
	self assert: (selection includesPackage: ClyClass1FromP1Mock package).
	self deny: (selection includesPackage: ClySubclassMOfClass1FromP2Mock package)
]

{ #category : 'tests' }
ClyFullBrowserSelectionTest >> testIncludesTheClassOfASelectedComment [
	| commentItem selection |
	commentItem := ClyClassComment convertToCalypsoBrowserItem: (ClyClassComment of: ClyClass1FromP1Mock).
	selection := ClyFullBrowserSelection packages: #() projects: #() classItems: { commentItem }.
	self assert: (selection includesClass: ClyClass1FromP1Mock)
]

{ #category : 'tests' }
ClyFullBrowserSelectionTest >> testIncludesThePackagesOfASelectedProject [
	| project selection |
	project := Project baseline: BaselineOfCalypsoNavigationModel.
	selection := ClyFullBrowserSelection packages: #() projects: { project } classItems: #().
	self assert: (selection includesPackage: ClyRowDecoration package).
	self deny: (selection includesPackage: ClyClass1FromP1Mock package)
]
