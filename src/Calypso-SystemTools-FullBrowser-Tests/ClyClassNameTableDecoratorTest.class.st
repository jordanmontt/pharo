Class {
	#name : 'ClyClassNameTableDecoratorTest',
	#superclass : 'TestCase',
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'helpers' }
ClyClassNameTableDecoratorTest >> cellOfClass: aClass inPackages: packages [

	| item context cell |
	item := ClyDataSourceItem new browserItem: (ClyClass convertToCalypsoBrowserItem: aClass).
	context := ClyFullBrowserClassContext new.
	context selectedItems: { item }.
	context browserSelection: (ClyFullBrowserSelection packages: packages projects: #() classItems: #()).
	cell := ClyRecordingItemCellMorph new.
	cell label contents: aClass name.
	ClyClassNameTableDecorator decorateMainTableCell: cell inContext: context.
	^ cell
]

{ #category : 'helpers' }
ClyClassNameTableDecoratorTest >> extensionColor [

	^ Smalltalk ui theme classExtensionColor
]

{ #category : 'tests' }
ClyClassNameTableDecoratorTest >> testClassHasItsFullNameWhenSeveralPackagesAreSelected [
	| packages cell |
	packages := { ClyClass1FromP1Mock package. ClySubclassMOfClass1FromP2Mock package }.
	cell := self cellOfClass: ClyClass1FromP1Mock inPackages: packages.
	self assert: cell label contents equals: 'ClyClass1FromP1Mock (Calypso-SystemQueries-Tests-P1WithHierarchy)'
]

{ #category : 'tests' }
ClyClassNameTableDecoratorTest >> testClassKeepsItsNameWhenOnePackageIsSelected [
	| cell |
	cell := self cellOfClass: ClyClass1FromP1Mock inPackages: { ClyClass1FromP1Mock package }.
	self assert: cell label contents equals: 'ClyClass1FromP1Mock'
]

{ #category : 'tests' }
ClyClassNameTableDecoratorTest >> testClassOfASelectedPackageHasItsUsualColor [
	| cell |
	cell := self cellOfClass: ClyClass1FromP1Mock inPackages: { ClyClass1FromP1Mock package }.
	self deny: cell label color equals: self extensionColor
]

{ #category : 'tests' }
ClyClassNameTableDecoratorTest >> testClassOfAnotherPackageHasTheExtensionColor [
	| cell |
	cell := self cellOfClass: ClySubclassLOfClass0FromPExtendedByP1Mock inPackages: { ClyClass1FromP1Mock package }.
	self assert: cell label color equals: self extensionColor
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
	others := ClyTableDecorator allSubclasses copyWithout: ClyClassNameTableDecorator.
	self assert: (others allSatisfy: [ :each | ClyClassNameTableDecorator priority < each priority ])
]
