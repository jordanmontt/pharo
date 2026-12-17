Class {
	#name : 'ClyRowButtonTest',
	#superclass : 'TestCase',
	#category : 'Calypso-NavigationModel-Tests',
	#package : 'Calypso-NavigationModel-Tests'
}

{ #category : 'tests' }
ClyRowButtonTest >> testKeepsWhatItShowsAndWhatItRuns [
	| activator button |
	activator := Object new.
	button := ClyRowButton iconName: #testGreen help: 'Run the tests' activator: activator.
	self assert: button iconName equals: #testGreen.
	self assert: button help equals: 'Run the tests'.
	self assert: button activator identicalTo: activator
]
