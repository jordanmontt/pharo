Extension { #name : 'ClyFullVisibilityLevel' }

{ #category : '*Calypso-SystemTools-Core' }
ClyFullVisibilityLevel >> decorateMethodGroupTableCell: aRowDecoration inContext: itemContext [
	aRowDecoration addExtraIcon: #hierarchy.
	aRowDecoration addExtraCheckbox: (ClyMethodVisibilityCheckbox for: itemContext level: self)
]
