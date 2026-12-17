"
I decorate table with special double icon (up and down arrows) for overridden and overriding methods.
I add two or one iconic buttons as single icon which allow to open overridden or overriding methods for selected item.

I am activated only in browser with installed ClyInheritanceAnalysisBrowserPlugin
"
Class {
	#name : 'ClyOverriddenMethodTableDecorator',
	#superclass : 'ClyMethodTableDecorator',
	#category : 'Calypso-SystemPlugins-InheritanceAnalysis-Browser',
	#package : 'Calypso-SystemPlugins-InheritanceAnalysis-Browser'
}

{ #category : 'decoration' }
ClyOverriddenMethodTableDecorator class >> browserPluginClass [
	^ClyInheritanceAnalysisBrowserPlugin
]

{ #category : 'decoration' }
ClyOverriddenMethodTableDecorator class >> decorateMainTableCell: anItemCellMorph inContext: itemContext [

	| commands |
	commands := OrderedCollection new: 2.
	"The arrows are shown one above the other, the one to the overridden methods on top"
	(itemContext lastSelectedItem isMarkedWith: ClyOverridingMethodTag) ifTrue: [
		commands add: ClyShowOverriddenMethodsCommand new].
	(itemContext lastSelectedItem isMarkedWith: ClyOverriddenMethodTag) ifTrue: [
		commands add: ClyShowOverridingMethodsCommand new].

	self decorateTableCell: anItemCellMorph withCommands: commands inContext: itemContext
]

{ #category : 'decoration' }
ClyOverriddenMethodTableDecorator class >> decorateTableCell: anItemCellMorph of: aDataSourceItem [
]

{ #category : 'decoration' }
ClyOverriddenMethodTableDecorator class >> decorateTableCell: anItemCellMorph withCommands: commands inContext: itemContext [

	| activator buttons |
	buttons := commands collect: [ :each |
		activator := ClyCommandActivator new
			command: each;
			context: itemContext.
		each rowButtonUsing: activator ].
	anItemCellMorph definitionButtons: buttons
]

{ #category : 'decoration' }
ClyOverriddenMethodTableDecorator class >> priority [
	^800
]

{ #category : 'testing' }
ClyOverriddenMethodTableDecorator class >> wantsDecorateTableCellOf: aDataSourceItem [

	^(aDataSourceItem isMarkedWith: ClyOverridingMethodTag)
		or: [ aDataSourceItem isMarkedWith: ClyOverriddenMethodTag ]
]
