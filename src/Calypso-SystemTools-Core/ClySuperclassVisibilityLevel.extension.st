Extension { #name : 'ClySuperclassVisibilityLevel' }

{ #category : '*Calypso-SystemTools-Core' }
ClySuperclassVisibilityLevel >> decorateMethodGroupTableCell: aRowDecoration inContext: itemContext [
	aRowDecoration definitionCheckbox: (ClyMethodVisibilityCheckbox for: itemContext level: self)
]
