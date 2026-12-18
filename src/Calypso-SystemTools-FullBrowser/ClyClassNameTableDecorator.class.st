"
I decorate the names of classes in the class pane of the full browser, from what is selected in its package pane. A class whose package is not part of the selection, shown because a selected package extends it, has the extension colour. When several packages are selected, a class shows its package after its name.

I ask the context of the row for the selection (`browserSelection`), never the browser. I run before every other decorator, as the browser named the row before decorating it, so that the others can still change its colour or style.
"
Class {
	#name : 'ClyClassNameTableDecorator',
	#superclass : 'ClyTableDecorator',
	#category : 'Calypso-SystemTools-FullBrowser-UI',
	#package : 'Calypso-SystemTools-FullBrowser',
	#tag : 'UI'
}

{ #category : 'decoration' }
ClyClassNameTableDecorator class >> decorateMainTableCell: anItemCellMorph inContext: itemContext [

	| selection classItem definition |
	selection := itemContext browserSelection.
	classItem := itemContext lastSelectedItem browserItem.
	definition := classItem systemDefinition.
	selection hasSeveralPackages ifTrue: [ anItemCellMorph text: (definition printFullNameOf: classItem) ].
	(selection includesPackage: definition definingPackage) ifFalse: [ anItemCellMorph colorMeaning: #extension ]
]

{ #category : 'decoration' }
ClyClassNameTableDecorator class >> decorateTableCell: anItemCellMorph of: aDataSourceItem [
	"Only the main column shows the name"
]

{ #category : 'decoration' }
ClyClassNameTableDecorator class >> priority [
	"The browser named a row before any decorator, so I come first and the others can still change its colour or style"

	^ -1
]

{ #category : 'testing' }
ClyClassNameTableDecorator class >> wantsDecorateTableCellInContext: itemContext [
	"The names are part of the browser, not of a plugin"

	^ true
]
