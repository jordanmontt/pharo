Extension { #name : 'ClyInheritedMethodGroup' }

{ #category : '*Calypso-SystemTools-FullBrowser' }
ClyInheritedMethodGroup class >> calypsoSystemToolsFullBrowserCommandsIn: aCommandMap [

	<calypsoCommands>
	(aCommandMap contextMenu group: ClyMethodGroupExtraMenuGroup)
		add: SycInspectVariableCommand order: 10;
		add: ClyInvertMethodVisibilityHierarchyCommand order: 20;
		add: ClyInvertVariableOrderCommand order: 30
]

{ #category : '*Calypso-SystemTools-FullBrowser' }
ClyInheritedMethodGroup >> decorateTableCell: aRowDecoration inContext: itemContext [
	super decorateTableCell: aRowDecoration inContext: itemContext.

	visibilityLevels do: [ :each |
		each decorateMethodGroupTableCell: aRowDecoration of: itemContext lastSelectedItem ]
]
