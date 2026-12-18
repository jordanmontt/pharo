"
I decorate the names of methods in the method pane of the full browser, from what is selected in its package and class panes. A method whose package is not part of the selection, an extension, has the extension colour. When several classes are selected, a method shows its class after its name. Otherwise a method of a class that is not selected, such as an inherited method shown by the superclass checkbox, is italic and shows its class.

I ask the context of the row for the selection (`browserSelection`), never the browser. I run before every other decorator, as the browser named the row before decorating it, so that the others can still change its colour or style.
"
Class {
	#name : 'ClyMethodNameTableDecorator',
	#superclass : 'ClyTableDecorator',
	#category : 'Calypso-SystemTools-FullBrowser-UI',
	#package : 'Calypso-SystemTools-FullBrowser',
	#tag : 'UI'
}

{ #category : 'decoration' }
ClyMethodNameTableDecorator class >> decorateMainTableCell: anItemCellMorph inContext: itemContext [

	| selection methodItem definition |
	selection := itemContext browserSelection.
	methodItem := itemContext lastSelectedItem browserItem.
	definition := methodItem systemDefinition.
	(selection includesPackage: definition definingPackage) ifFalse: [ anItemCellMorph colorMeaning: #extension ].
	selection hasSeveralClasses ifTrue: [ ^ anItemCellMorph text: (definition printFullNameOf: methodItem) ].
	(selection includesClass: definition definingClass) ifTrue: [ ^ self ].
	anItemCellMorph beItalic.
	anItemCellMorph text: (definition printFullNameOf: methodItem)
]

{ #category : 'decoration' }
ClyMethodNameTableDecorator class >> decorateTableCell: anItemCellMorph of: aDataSourceItem [
	"Only the main column shows the name"
]

{ #category : 'decoration' }
ClyMethodNameTableDecorator class >> priority [
	"The browser named a row before any decorator, so I come first and the others can still change its colour or style"

	^ -1
]

{ #category : 'testing' }
ClyMethodNameTableDecorator class >> wantsDecorateTableCellInContext: itemContext [
	"The names are part of the browser, not of a plugin"

	^ true
]
