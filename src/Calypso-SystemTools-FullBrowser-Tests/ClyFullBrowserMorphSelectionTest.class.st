Class {
	#name : 'ClyFullBrowserMorphSelectionTest',
	#superclass : 'TestCase',
	#instVars : [
		'browser'
	],
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'running' }
ClyFullBrowserMorphSelectionTest >> setUp [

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
ClyFullBrowserMorphSelectionTest >> testBrowserSelectionHasThePackagesOfTheSelectedProject [
	| project context |
	project := Project baseline: BaselineOfCalypsoNavigationModel.
	browser switchToProjects.
	browser packageView selection selectItemsWith: { project }.
	context := browser createCommandContext.
	self assert: (context browserSelection includesPackage: ClyRowDecoration package)
]

{ #category : 'tests' }
ClyFullBrowserMorphSelectionTest >> testBrowserSelectionHasTheSelectedClass [
	| context |
	browser selectClass: ClyClass1FromP1Mock.
	context := browser createCommandContext.
	self assert: (context browserSelection includesClass: ClyClass1FromP1Mock)
]

{ #category : 'tests' }
ClyFullBrowserMorphSelectionTest >> testBrowserSelectionHasTheSelectedPackage [
	| package context |
	package := ClyClass1FromP1Mock package.
	browser selectPackage: package.
	context := browser createCommandContext.
	self assert: (context browserSelection includesPackage: package)
]
