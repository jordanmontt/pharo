Extension { #name : 'ClyItemGroup' }

{ #category : '*Deprecated15' }
ClyItemGroup >> decorateTableCell: aRowDecoration of: groupItem [

	self deprecated: 'Groups decorate their row from its context: override decorateTableCell:inContext: instead' in: #Pharo15.
	self isEditableGroup ifFalse: [
		aRowDecoration colorMeaning: #computed]
]
