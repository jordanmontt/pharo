Extension { #name : 'ClyVarDefinitionMethodGroup' }

{ #category : '*Calypso-SystemTools-FullBrowser' }
ClyVarDefinitionMethodGroup >> decorateTableCell: aRowDecoration inContext: itemContext [
	super decorateTableCell: aRowDecoration inContext: itemContext.

	aRowDecoration beSmaller.
	aRowDecoration colorMeaning: #secondary
]
