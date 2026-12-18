"
I decorate table of critiques with severity level icon
"
Class {
	#name : 'ClyCritiquesTableDecorator',
	#superclass : 'ClyTableDecorator',
	#category : 'Calypso-SystemPlugins-Critic-Browser',
	#package : 'Calypso-SystemPlugins-Critic-Browser'
}

{ #category : 'decoration' }
ClyCritiquesTableDecorator class >> browserPluginClass [
	^ClyCriticBrowserPlugin
]

{ #category : 'decoration' }
ClyCritiquesTableDecorator class >> decorateMainTableCell: anItemCellMorph of: aDataSourceItem [
	super decorateMainTableCell: anItemCellMorph of: aDataSourceItem.

	anItemCellMorph definitionIcon: (aDataSourceItem getProperty: ClyCritiqueSeverityProperty) iconName
]

{ #category : 'decoration' }
ClyCritiquesTableDecorator class >> decorateTableCell: anItemCellMorph of: aDataSourceItem [
	"The critiques table stripes its rows itself"
]
