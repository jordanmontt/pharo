Extension { #name : 'ClyMethodGroup' }

{ #category : '*Calypso-Browser' }
ClyMethodGroup >> decorateTableCell: aRowDecoration inContext: itemContext [
	"For compatibility, decorateMethodGroupTableCell:of: keeps its name, but it now receives a description instead of the cell"
	super decorateTableCell: aRowDecoration inContext: itemContext.

	methodQuery decorateMethodGroupTableCell: aRowDecoration of: itemContext lastSelectedItem
]
