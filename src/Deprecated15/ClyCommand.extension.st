Extension { #name : 'ClyCommand' }

{ #category : '*Deprecated15' }
ClyCommand >> createTableCellButtonUsing: aCommandActivator [

	| icon |
	self deprecated: 'Rows describe their buttons: use rowButtonUsing:, and the cell draws them' in: #Pharo15.
	icon := self tableCellIcon.

	^self createTableCellButtonWith: icon using: aCommandActivator
]

{ #category : '*Deprecated15' }
ClyCommand >> createTableCellButtonWith: anIcon using: aCommandActivator [

	self deprecated: 'Rows describe their buttons: use rowButtonUsing:, and the cell draws them' in: #Pharo15.
	^IconicButtonMorph new
		target: aCommandActivator;
		actionSelector: #executeCommand;
		color: Color transparent;
		helpText: self name;
		borderWidth: 0;
		labelGraphic: anIcon;
		extent: anIcon extent
]

{ #category : '*Deprecated15' }
ClyCommand >> tableCellIcon [

	self deprecated: 'Rows show icons by name: override tableCellIconName instead' in: #Pharo15.
	^self secureMenuIcon
]
