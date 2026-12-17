"
I describe a button of a row, without drawing it: the name of its icon, its help text, and the activator to run when it is clicked, a `ClyCommandActivator` in the browser. Decorators put me in a `ClyRowDecoration`, and each UI draws its own button for me and runs my activator. I never send anything to the activator myself.
"
Class {
	#name : 'ClyRowButton',
	#superclass : 'Object',
	#instVars : [
		'iconName',
		'help',
		'activator'
	],
	#category : 'Calypso-NavigationModel-Model',
	#package : 'Calypso-NavigationModel',
	#tag : 'Model'
}

{ #category : 'instance creation' }
ClyRowButton class >> iconName: aSymbol help: aString activator: anActivator [

	^ self new initializeIconName: aSymbol help: aString activator: anActivator
]

{ #category : 'accessing' }
ClyRowButton >> activator [

	^ activator
]

{ #category : 'accessing' }
ClyRowButton >> help [

	^ help
]

{ #category : 'accessing' }
ClyRowButton >> iconName [

	^ iconName
]

{ #category : 'initialization' }
ClyRowButton >> initializeIconName: aSymbol help: aString activator: anActivator [

	iconName := aSymbol.
	help := aString.
	activator := anActivator
]
