Extension { #name : 'ClyMethodVisibilityLevel' }

{ #category : '*Deprecated15' }
ClyMethodVisibilityLevel >> decorateMethodGroupTableCell: aRowDecoration of: groupItem [

	self deprecated: 'Levels decorate in the context of their row: implement decorateMethodGroupTableCell:inContext: instead' in: #Pharo15.
	self subclassResponsibility
]
