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

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testClassExtendedByTheSelectedPackageHasTheExtensionColor [
	| label |
	browser selectPackage: ClyClass1FromP1Mock package.
	label := self labelOfClass: ClySubclassLOfClass0FromPExtendedByP1Mock.
	self assert: label color equals: self extensionColor
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testClassHasItsNameWhenOnePackageIsSelected [
	| label |
	browser selectPackage: ClyClass1FromP1Mock package.
	label := self labelOfClass: ClyClass1FromP1Mock.
	self assert: label contents equals: 'ClyClass1FromP1Mock'
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testExtensionMethodHasTheExtensionColor [
	| label |
	browser selectClass: ClySubclassLOfClass0FromPExtendedByP1Mock.
	label := self labelOfMethod: ClySubclassLOfClass0FromPExtendedByP1Mock >> #extensionMethodFromSubclassL.
	self assert: label color equals: self extensionColor
]

{ #category : 'tests' }
ClyFullBrowserItemNameTest >> testMethodHasItsNameWhenOneClassIsSelected [
	| label |
	browser selectClass: ClyClass1FromP1Mock.
	label := self labelOfMethod: ClyClass1FromP1Mock >> #instanceSideVar2.
	self assert: label contents equals: 'instanceSideVar2'
]
