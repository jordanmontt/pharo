"
I am what is selected in the package and class panes of a full browser, as plain objects: the selected packages, the selected projects and the rows of the selected classes. A context keeps me, so that the decorators of a row can ask about the selection without asking the browser, and a test can build me without a browser.

A package is part of the selection when it is selected, or when a selected project includes it. A class is selected when it is the object of a selected row, or the class that row is defined by, such as the class of a selected comment.
"
Class {
	#name : 'ClyFullBrowserSelection',
	#superclass : 'Object',
	#instVars : [
		'packages',
		'projects',
		'classItems'
	],
	#category : 'Calypso-SystemTools-FullBrowser-Contexts',
	#package : 'Calypso-SystemTools-FullBrowser',
	#tag : 'Contexts'
}

{ #category : 'instance creation' }
ClyFullBrowserSelection class >> packages: selectedPackages projects: selectedProjects classItems: selectedClassItems [

	^ self new initializePackages: selectedPackages projects: selectedProjects classItems: selectedClassItems
]

{ #category : 'testing' }
ClyFullBrowserSelection >> hasSeveralClasses [

	^ classItems size > 1
]

{ #category : 'testing' }
ClyFullBrowserSelection >> hasSeveralPackages [

	^ packages size > 1
]

{ #category : 'testing' }
ClyFullBrowserSelection >> includesClass: aClass [

	^ classItems anySatisfy: [ :each |
		  each actualObject == aClass or: [ each systemDefinition definingClass == aClass ] ]
]

{ #category : 'testing' }
ClyFullBrowserSelection >> includesPackage: aPackage [

	(packages includes: aPackage) ifTrue: [ ^ true ].
	^ projects anySatisfy: [ :each | each includesPackage: aPackage ]
]

{ #category : 'initialization' }
ClyFullBrowserSelection >> initializePackages: selectedPackages projects: selectedProjects classItems: selectedClassItems [

	packages := selectedPackages.
	projects := selectedProjects.
	classItems := selectedClassItems
]
