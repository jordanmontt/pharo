Class {
	#name : 'ClyFullBrowserItemNameTest',
	#superclass : 'TestCase',
	#instVars : [
		'browser'
	],
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'helpers' }
ClyFullBrowserItemNameTest >> extensionColor [

	^ browser theme classExtensionColor
]

{ #category : 'helpers' }
ClyFullBrowserItemNameTest >> isItalic: aLabel [

	^ aLabel emphasis anyMask: TextEmphasis italic emphasisCode
]

{ #category : 'helpers' }
ClyFullBrowserItemNameTest >> labelOf: anObject in: aQueryView [

	| items item cell |
	items := (1 to: aQueryView itemCount) collect: [ :index | aQueryView itemAt: index ].
	item := items detect: [ :each | each actualObject == anObject ].
	cell := aQueryView mainColumn createCellFor: item in: aQueryView.
	^ cell label
]

{ #category : 'helpers' }
ClyFullBrowserItemNameTest >> labelOfClass: aClass [

	^ self labelOf: aClass in: browser classView
]

{ #category : 'helpers' }
ClyFullBrowserItemNameTest >> labelOfMethod: aMethod [

	^ self labelOf: aMethod in: browser methodView
]

{ #category : 'helpers' }
ClyFullBrowserItemNameTest >> selectClasses: classes [

	browser classView selection selectItemsWith: classes
]

{ #category : 'helpers' }
ClyFullBrowserItemNameTest >> selectPackages: packages [

	browser packageView selection selectItemsWith: packages
]

{ #category : 'running' }
ClyFullBrowserItemNameTest >> setUp [

	| environment |
	super setUp.
	environment := ClyNavigationEnvironment overSystemEnvironment: ClySystemEnvironment currentImage.
	environment detachFromSystem.
	browser := ClyFullBrowserMorph new.
	browser navigationEnvironment: environment.
	browser plugins removeAll.
	browser prepareInitialState
]

{ #category : 'helpers' }
ClyFullBrowserItemNameTest >> showSuperclassMethods: aSuperclass [

	| scope |
	scope := ClyClassScope
		         ofAll: { browser classSelection lastSelectedItem actualObject. aSuperclass }
		         in: browser navigationEnvironment.
	browser restrictMethodVisibilityBy: scope
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testClassExtendedByTheSelectedPackageHasTheExtensionColor [
	| label |
	browser selectPackage: ClyClass1FromP1Mock package.
	label := self labelOfClass: ClySubclassLOfClass0FromPExtendedByP1Mock.
	self assert: label color equals: self extensionColor
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testClassHasItsFullNameWhenSeveralPackagesAreSelected [
	| label |
	self selectPackages: { ClyClass1FromP1Mock package. ClySubclassMOfClass1FromP2Mock package }.
	label := self labelOfClass: ClyClass1FromP1Mock.
	self assert: label contents equals: 'ClyClass1FromP1Mock (Calypso-SystemQueries-Tests-P1WithHierarchy)'
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testClassHasItsNameWhenOnePackageIsSelected [
	| label |
	browser selectPackage: ClyClass1FromP1Mock package.
	label := self labelOfClass: ClyClass1FromP1Mock.
	self assert: label contents equals: 'ClyClass1FromP1Mock'
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testClassOfTheSelectedPackageHasItsUsualColor [
	| label |
	browser selectPackage: ClyClass1FromP1Mock package.
	label := self labelOfClass: ClyClass1FromP1Mock.
	self deny: label color equals: self extensionColor
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testClassSideMethodOfTheSelectedClassIsNotItalic [
	| label |
	browser selectClass: ClyClass1FromP1Mock.
	browser switchToMetaLevelScope: ClyClassSideScope.
	label := self labelOfMethod: ClyClass1FromP1Mock class >> #classSideMethodFromClass1.
	self deny: (self isItalic: label)
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testExtensionMethodHasTheExtensionColor [
	| label |
	browser selectClass: ClySubclassLOfClass0FromPExtendedByP1Mock.
	label := self labelOfMethod: ClySubclassLOfClass0FromPExtendedByP1Mock >> #extensionMethodFromSubclassL.
	self assert: label color equals: self extensionColor
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testInheritedMethodHasItsFullName [
	| label |
	browser selectClass: ClySubclassN1OfClass1FromP1Mock.
	self showSuperclassMethods: ClyClass1FromP1Mock.
	label := self labelOfMethod: ClyClass1FromP1Mock >> #superclassTag1Method.
	self assert: label contents equals: 'superclassTag1Method (ClyClass1FromP1Mock)'
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testInheritedMethodIsItalic [
	| label |
	browser selectClass: ClySubclassN1OfClass1FromP1Mock.
	self showSuperclassMethods: ClyClass1FromP1Mock.
	label := self labelOfMethod: ClyClass1FromP1Mock >> #superclassTag1Method.
	self assert: (self isItalic: label)
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testMethodHasItsFullNameWhenSeveralClassesAreSelected [
	| label |
	browser selectPackage: ClyClass1FromP1Mock package.
	self selectClasses: { ClyClass1FromP1Mock. ClyClass2FromP1Mock }.
	label := self labelOfMethod: ClyClass1FromP1Mock >> #instanceSideVar2.
	self assert: label contents equals: 'instanceSideVar2 (ClyClass1FromP1Mock)'
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testMethodHasItsNameWhenOneClassIsSelected [
	| label |
	browser selectClass: ClyClass1FromP1Mock.
	label := self labelOfMethod: ClyClass1FromP1Mock >> #instanceSideVar2.
	self assert: label contents equals: 'instanceSideVar2'
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testMethodOfTheSelectedClassIsNotItalic [
	| label |
	browser selectClass: ClyClass1FromP1Mock.
	label := self labelOfMethod: ClyClass1FromP1Mock >> #instanceSideVar2.
	self deny: (self isItalic: label)
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testMethodOfTheSelectedPackageHasItsUsualColor [
	| label |
	browser selectClass: ClyClass1FromP1Mock.
	label := self labelOfMethod: ClyClass1FromP1Mock >> #instanceSideVar2.
	self deny: label color equals: self extensionColor
]
