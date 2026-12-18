Class {
	#name : 'ClyFullBrowserContextTest',
	#superclass : 'TestCase',
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'tests' }
ClyFullBrowserContextTest >> testKeepsTheBrowserSelectionItIsGiven [
	| selection context |
	selection := ClyFullBrowserSelection packages: #() projects: #() classItems: #().
	context := ClyFullBrowserContext new.
	context browserSelection: selection.
	self assert: context browserSelection identicalTo: selection
]
