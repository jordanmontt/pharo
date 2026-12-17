Extension { #name : 'ClyCommand' }

{ #category : '*Calypso-Browser' }
ClyCommand >> browserTabActionIcon [

	^self secureMenuIcon
]

{ #category : '*Calypso-Browser' }
ClyCommand >> createTableCellButtonUsing: aCommandActivator [

	| icon |
	icon := self tableCellIcon.

	^self createTableCellButtonWith: icon using: aCommandActivator
]

{ #category : '*Calypso-Browser' }
ClyCommand >> createTableCellButtonWith: anIcon using: aCommandActivator [

	^IconicButtonMorph new
		target: aCommandActivator;
		actionSelector: #executeCommand;
		color: Color transparent;
		helpText: self name;
		borderWidth: 0;
		labelGraphic: anIcon;
		extent: anIcon extent
]

{ #category : '*Calypso-Browser' }
ClyCommand >> decorateTableCell: anItemCellMorph using: aCommandActivator [

	| button |
	button := self rowButtonUsing: aCommandActivator.

	self decorateTableCell: anItemCellMorph with: button
]

{ #category : '*Calypso-Browser' }
ClyCommand >> decorateTableCell: anItemCellMorph with: aRowButton [

	anItemCellMorph definitionButtons: { aRowButton }
]

{ #category : '*Calypso-Browser' }
ClyCommand >> defaultToolbarItemName [
	^self name
]

{ #category : '*Calypso-Browser' }
ClyCommand >> rowButtonUsing: aCommandActivator [

	^ ClyRowButton iconName: self tableCellIconName help: self tableCellHelp activator: aCommandActivator
]

{ #category : '*Calypso-Browser' }
ClyCommand >> tableCellHelp [

	^ self name
]

{ #category : '*Calypso-Browser' }
ClyCommand >> tableCellIcon [

	^self secureMenuIcon
]

{ #category : '*Calypso-Browser' }
ClyCommand >> tableCellIconName [
	"A missing icon shows as an error, as in the menus"

	^ self iconName ifNil: [ #error ]
]
