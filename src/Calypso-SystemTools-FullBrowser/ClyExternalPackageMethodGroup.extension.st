Extension { #name : 'ClyExternalPackageMethodGroup' }

{ #category : '*Calypso-SystemTools-FullBrowser' }
ClyExternalPackageMethodGroup >> decorateTableCell: aRowDecoration inContext: itemContext [
	super decorateTableCell: aRowDecoration inContext: itemContext.

	aRowDecoration definitionIcon: #protocolExtension.

	(itemContext browserSelection includesPackage: self package)
		ifTrue: [ aRowDecoration beBold]
		ifFalse: [ aRowDecoration colorMeaning: #extension]
]
