"
I decorate methods with flag in the table with special icon
"
Class {
	#name : 'ClyFlagMethodTableDecorator',
	#superclass : 'ClyMethodTableDecorator',
	#category : 'Calypso-SystemPlugins-Flags-Browser',
	#package : 'Calypso-SystemPlugins-Flags-Browser'
}

{ #category : 'decoration' }
ClyFlagMethodTableDecorator class >> decorateMainTableCell: anItemCellMorph of: aDataSourceItem [

	super decorateMainTableCell: anItemCellMorph of: aDataSourceItem.

	anItemCellMorph definitionIcon: #flag
]

{ #category : 'decoration' }
ClyFlagMethodTableDecorator class >> decorateTableCell: anItemCellMorph of: aDataSourceItem [
]

{ #category : 'decoration' }
ClyFlagMethodTableDecorator class >> priority [
	^900
]

{ #category : 'testing' }
ClyFlagMethodTableDecorator class >> wantsDecorateTableCellOf: aDataSourceItem [

	^aDataSourceItem isMarkedWith: ClyMethodFlag
]
