Extension { #name : 'ClyItemGroup' }

{ #category : '*Calypso-Browser' }
ClyItemGroup >> decorateTableCell: aRowDecoration inContext: itemContext [
	"A group that depends on what is selected in the browser asks itemContext"

	self isEditableGroup ifFalse: [
		aRowDecoration colorMeaning: #computed]
]
