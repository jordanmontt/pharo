"
I decorate tables in the full browser with special icon for methods and protocol which are named like ""see class side"".
The icon switches the browser to the class side
"
Class {
	#name : 'ClyClassSideLinkTableDecorator',
	#superclass : 'ClyTableDecorator',
	#category : 'Calypso-SystemTools-Core-TableDecorators',
	#package : 'Calypso-SystemTools-Core',
	#tag : 'TableDecorators'
}

{ #category : 'decoration' }
ClyClassSideLinkTableDecorator class >> decorateMainTableCell: anItemCellMorph inContext: itemContext [
	| command activator button |
	super decorateMainTableCell: anItemCellMorph inContext: itemContext.

	command := ClySwitchToClassSideCommand new.
	command context: itemContext.
	activator := ClyCommandActivator new
			command: command;
			context: itemContext.
	button := ClyRowButton iconName: #forward help: 'Switch to the class side' activator: activator.
	anItemCellMorph definitionButtons: { button }
]

{ #category : 'decoration' }
ClyClassSideLinkTableDecorator class >> decorateTableCell: anItemCellMorph of: aDataSourceItem [
]

{ #category : 'decoration' }
ClyClassSideLinkTableDecorator class >> priority [
	^100000
]

{ #category : 'decoration' }
ClyClassSideLinkTableDecorator class >> wantsDecorateTableCellOf: aDataSourceItem [

	| tagName |
	tagName := aDataSourceItem name asLowercase.
	^#('see class side' 'seeclassside')
		anySatisfy: [ :each | tagName beginsWith: each ]
]
