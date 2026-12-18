Class {
	#name : 'ClyMethodNameTableDecoratorTest',
	#superclass : 'TestCase',
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'helpers' }
ClyMethodNameTableDecoratorTest >> decorationOfMethod: aMethod inClasses: classes [

	^ self decorationOfMethod: aMethod inPackages: { ClyClass1FromP1Mock package } classes: classes
]

{ #category : 'helpers' }
ClyMethodNameTableDecoratorTest >> decorationOfMethod: aMethod inPackages: packages classes: classes [

	| item classItems context decoration |
	item := ClyDataSourceItem new browserItem: (ClyMethod convertToCalypsoBrowserItem: aMethod).
	classItems := classes collect: [ :each | ClyClass convertToCalypsoBrowserItem: each ].
	context := ClyFullBrowserMethodContext new.
	context selectedItems: { item }.
	context browserSelection: (ClyFullBrowserSelection packages: packages projects: #() classItems: classItems).
	decoration := ClyRowDecoration new.
	ClyMethodNameTableDecorator decorateMainTableCell: decoration inContext: context.
	^ decoration
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testClassSideMethodOfTheSelectedClassIsNotItalic [
	| decoration |
	decoration := self
		              decorationOfMethod: ClyClass1FromP1Mock class >> #classSideMethodFromClass1
		              inClasses: { ClyClass1FromP1Mock }.
	self deny: decoration isItalic
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testDecoratesEvenWithoutPlugins [
	| context |
	context := ClyFullBrowserMethodContext for: ClyFullBrowserMorph new.
	self assert: (ClyMethodNameTableDecorator wantsDecorateTableCellInContext: context)
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testInheritedMethodHasItsFullName [
	| decoration |
	decoration := self
		              decorationOfMethod: ClyClass1FromP1Mock >> #superclassTag1Method
		              inClasses: { ClySubclassN1OfClass1FromP1Mock }.
	self assert: decoration text equals: 'superclassTag1Method (ClyClass1FromP1Mock)'
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testInheritedMethodIsItalic [
	| decoration |
	decoration := self
		              decorationOfMethod: ClyClass1FromP1Mock >> #superclassTag1Method
		              inClasses: { ClySubclassN1OfClass1FromP1Mock }.
	self assert: decoration isItalic
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testInheritedMethodIsNotItalicWhenSeveralClassesAreSelected [
	| decoration |
	decoration := self
		              decorationOfMethod: ClyClass1FromP1Mock >> #superclassTag1Method
		              inClasses: { ClySubclassN1OfClass1FromP1Mock. ClyClass2FromP1Mock }.
	self deny: decoration isItalic
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testMethodHasItsFullNameWhenSeveralClassesAreSelected [
	| decoration |
	decoration := self
		              decorationOfMethod: ClyClass1FromP1Mock >> #instanceSideVar2
		              inClasses: { ClyClass1FromP1Mock. ClyClass2FromP1Mock }.
	self assert: decoration text equals: 'instanceSideVar2 (ClyClass1FromP1Mock)'
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testMethodHasNoTextWhenOnlyItsClassIsSelected [
	| decoration |
	decoration := self decorationOfMethod: ClyClass1FromP1Mock >> #instanceSideVar2 inClasses: { ClyClass1FromP1Mock }.
	self deny: decoration hasText
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testMethodOfASelectedPackageHasItsUsualColor [
	| decoration |
	decoration := self decorationOfMethod: ClyClass1FromP1Mock >> #instanceSideVar2 inClasses: { ClyClass1FromP1Mock }.
	self assert: decoration colorMeaning equals: #normal
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testMethodOfAnotherPackageHasTheExtensionColor [
	| method decoration |
	method := ClySubclassLOfClass0FromPExtendedByP1Mock >> #extensionMethodFromSubclassL.
	decoration := self
		              decorationOfMethod: method
		              inPackages: { ClySubclassLOfClass0FromPExtendedByP1Mock package }
		              classes: { ClySubclassLOfClass0FromPExtendedByP1Mock }.
	self assert: decoration colorMeaning equals: #extension
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testMethodOfTheSelectedClassIsNotItalic [
	| decoration |
	decoration := self decorationOfMethod: ClyClass1FromP1Mock >> #instanceSideVar2 inClasses: { ClyClass1FromP1Mock }.
	self deny: decoration isItalic
]

{ #category : 'tests' }
ClyMethodNameTableDecoratorTest >> testRunsBeforeEveryOtherDecorator [
	| others |
	others := ClyTableDecorator allSubclasses copyWithoutAll: { ClyMethodNameTableDecorator. ClyClassNameTableDecorator }.
	self assert: (others allSatisfy: [ :each | ClyMethodNameTableDecorator priority < each priority ])
]
