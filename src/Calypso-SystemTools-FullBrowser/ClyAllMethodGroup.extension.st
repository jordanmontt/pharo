Extension { #name : 'ClyAllMethodGroup' }

{ #category : '*Calypso-SystemTools-FullBrowser' }
ClyAllMethodGroup >> decorateTableCell: aRowDecoration inContext: itemContext [
	super decorateTableCell: aRowDecoration inContext: itemContext.

	self isClassSide ifTrue: [
		aRowDecoration beBold]
]
