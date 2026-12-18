"
I decorate table with bold font for method groups and methods when full browser shows the class side
"
Class {
	#name : 'ClyClassSideBoldTableDecorator',
	#superclass : 'ClyTableDecorator',
	#category : 'Calypso-SystemTools-FullBrowser-UI',
	#package : 'Calypso-SystemTools-FullBrowser',
	#tag : 'UI'
}

{ #category : 'decoration' }
ClyClassSideBoldTableDecorator class >> decorateTableCell: anItemCellMorph of: aDataSourceItem [

	anItemCellMorph beBold
]

{ #category : 'testing' }
ClyClassSideBoldTableDecorator class >> wantsDecorateTableCellInContext: itemContext [

	^ (super wantsDecorateTableCellInContext: itemContext) and: [
		  itemContext metaLevelScope = ClyClassSideScope ]
]
