"
I delegate decoration of any group item to the group itself:

	groupItem actualObject decorateTableCell: anItemCellMorph of: groupItem
	
The actualObject is a kind ClyGroup. There are method, class and package groups.

If you introduce new kind of group then to activate this decorator you will need to annotate me with new decoration strategy for new context of this new group
"
Class {
	#name : 'ClyGroupItemTableDecorator',
	#superclass : 'ClyTableDecorator',
	#category : 'Calypso-SystemTools-Core-TableDecorators',
	#package : 'Calypso-SystemTools-Core',
	#tag : 'TableDecorators'
}

{ #category : 'decoration' }
ClyGroupItemTableDecorator class >> decorateMainTableCell: anItemCellMorph inContext: itemContext [
	"The group fills a description of its row, and the cell draws it"

	anItemCellMorph showDecoration: (self decorationInContext: itemContext)
]

{ #category : 'decoration' }
ClyGroupItemTableDecorator class >> decorateTableCell: anItemCellMorph of: groupItem [
]

{ #category : 'decoration' }
ClyGroupItemTableDecorator class >> decorationInContext: itemContext [
	"The groups used to change the cell. Now they fill a description"

	| decoration |
	decoration := ClyRowDecoration new.
	itemContext lastSelectedItem actualObject decorateTableCell: decoration inContext: itemContext.
	^ decoration
]
