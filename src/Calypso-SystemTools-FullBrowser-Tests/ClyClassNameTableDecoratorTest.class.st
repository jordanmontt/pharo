Class {
	#name : 'ClyClassNameTableDecoratorTest',
	#superclass : 'TestCase',
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'helpers' }
ClyClassNameTableDecoratorTest >> decorationOfClass: aClass inPackages: packages [

	| item context decoration |
	item := ClyDataSourceItem new browserItem: (ClyClass convertToCalypsoBrowserItem: aClass).
	context := ClyFullBrowserClassContext new.
	context selectedItems: { item }.
	context browserSelection: (ClyFullBrowserSelection packages: packages projects: #() classItems: #()).
	decoration := ClyRowDecoration new.
	ClyClassNameTableDecorator decorateMainTableCell: decoration inContext: context.
	^ decoration
]

{ #category : 'tests' }
ClyClassNameTableDecoratorTest >> testClassHasItsFullNameWhenSeveralPackagesAreSelected [
	| packages decoration |
	packages := { ClyClass1FromP1Mock package. ClySubclassMOfClass1FromP2Mock package }.
	decoration := self decorationOfClass: ClyClass1FromP1Mock inPackages: packages.
	self assert: decoration text equals: 'ClyClass1FromP1Mock (Calypso-SystemQueries-Tests-P1WithHierarchy)'
]

{ #category : 'tests' }
ClyClassNameTableDecoratorTest >> testClassHasNoTextWhenOnePackageIsSelected [
	| decoration |
	decoration := self decorationOfClass: ClyClass1FromP1Mock inPackages: { ClyClass1FromP1Mock package }.
	self deny: decoration hasText
]

{ #category : 'tests' }
ClyClassNameTableDecoratorTest >> testClassOfASelectedPackageHasItsUsualColor [
	| decoration |
	decoration := self decorationOfClass: ClyClass1FromP1Mock inPackages: { ClyClass1FromP1Mock package }.
	self assert: decoration colorMeaning equals: #normal
]

{ #category : 'tests' }
ClyClassNameTableDecoratorTest >> testClassOfAnotherPackageHasTheExtensionColor [
	| decoration |
	decoration := self decorationOfClass: ClySubclassLOfClass0FromPExtendedByP1Mock inPackages: { ClyClass1FromP1Mock package }.
	self assert: decoration colorMeaning equals: #extension
]

{ #category : 'tests' }
ClyClassNameTableDecoratorTest >> testDecoratesEvenWithoutPlugins [
	| context |
	context := ClyFullBrowserClassContext for: ClyFullBrowserMorph new.
	self assert: (ClyClassNameTableDecorator wantsDecorateTableCellInContext: context)
]

{ #category : 'tests' }
ClyClassNameTableDecoratorTest >> testRunsBeforeEveryOtherDecorator [
	| others |
	others := ClyTableDecorator allSubclasses copyWithoutAll: { ClyClassNameTableDecorator. ClyMethodNameTableDecorator }.
	self assert: (others allSatisfy: [ :each | ClyClassNameTableDecorator priority < each priority ])
]
