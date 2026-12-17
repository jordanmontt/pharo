Class {
	#name : 'ClyItemDecorationTest',
	#superclass : 'TestCase',
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'helpers' }
ClyItemDecorationTest >> cellOf: anObject decoratedBy: aDecorator [

	^ self cellOf: anObject decoratedByAll: { aDecorator }
]

{ #category : 'helpers' }
ClyItemDecorationTest >> cellOf: anObject decoratedByAll: decorators [
	"The browser runs the decorators of a row one after the other, on the same cell"

	| cell item |
	cell := ClyRecordingItemCellMorph new.
	item := ClyDataSourceItem new browserItem: (ClyBrowserItem named: anObject name with: anObject).
	decorators do: [ :each | each decorateMainTableCell: cell of: item ].
	^ cell
]

{ #category : 'helpers' }
ClyItemDecorationTest >> cellOfItem: aDataSourceItem decoratedBy: aDecorator [

	| cell |
	cell := ClyRecordingItemCellMorph new.
	aDecorator decorateMainTableCell: cell of: aDataSourceItem.
	^ cell
]

{ #category : 'helpers' }
ClyItemDecorationTest >> iconNamesOf: anObject decoratedBy: aDecorator [

	^ (self cellOf: anObject decoratedBy: aDecorator) allIconNames asArray
]

{ #category : 'helpers' }
ClyItemDecorationTest >> iconNamesOfMethodDecoratedBy: aDecorator [

	^ (self cellOfItem: self methodItem decoratedBy: aDecorator) allIconNames asArray
]

{ #category : 'helpers' }
ClyItemDecorationTest >> labelOf: anObject decoratedBy: aDecorator [

	^ (self cellOf: anObject decoratedBy: aDecorator) label
]

{ #category : 'helpers' }
ClyItemDecorationTest >> methodItem [

	^ ClyDataSourceItem new browserItem: (ClyBrowserItem named: #tag1Method1 with: ClyClass1FromP1Mock >> #tag1Method1)
]

{ #category : 'helpers' }
ClyItemDecorationTest >> package [

	^ ClyClass1FromP1Mock package
]

{ #category : 'tests' }
ClyItemDecorationTest >> testAbstractClassIsItalicAndFaded [
	| cell plainColor |
	plainColor := ClyRecordingItemCellMorph new label color.
	cell := self cellOf: ClyClass1FromP1Mock decoratedBy: ClyAbstractClassTableDecorator.
	self assert: (cell label emphasis anyMask: TextEmphasis italic emphasisCode).
	self assert: cell label color equals: (cell fadedColorOf: plainColor)
]

{ #category : 'tests' }
ClyItemDecorationTest >> testAbstractClassKeepsTheStrikeOutOfDeprecation [
	| decorators cell |
	decorators := { ClyDeprecatedItemTableDecorator. ClyAbstractClassTableDecorator }.
	cell := self cellOf: ClyClass1FromP1Mock decoratedByAll: decorators.
	self assert: (cell label emphasis anyMask: TextEmphasis struckOut emphasisCode).
	self assert: (cell label emphasis anyMask: TextEmphasis italic emphasisCode)
]

{ #category : 'tests' }
ClyItemDecorationTest >> testAbstractMethodIsItalicAndFadedWithItsIcon [
	| plainColor cell |
	plainColor := ClyRecordingItemCellMorph new label color.
	cell := self cellOfItem: self methodItem decoratedBy: ClyAbstractMethodTableDecorator.
	self assert: cell allIconNames asArray equals: #( #abstract ).
	self assert: (cell label emphasis anyMask: TextEmphasis italic emphasisCode).
	self assert: cell label color equals: (cell fadedColorOf: plainColor)
]

{ #category : 'tests' }
ClyItemDecorationTest >> testClassCommentHasTheCommentsIcon [

	self assert: (self iconNamesOf: ClyClass1FromP1Mock decoratedBy: ClyClassCommentTableDecorator) equals: #( #comments )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testClassHasItsSystemIcon [

	self assert: (self iconNamesOf: ClyClass1FromP1Mock decoratedBy: ClyClassIconTableDecorator) equals: { ClyClass1FromP1Mock systemIconName }
]

{ #category : 'tests' }
ClyItemDecorationTest >> testClassSideIsBold [
	| label |
	label := self labelOf: ClyClass1FromP1Mock decoratedBy: ClyClassSideBoldTableDecorator.
	self assert: (label emphasis anyMask: TextEmphasis bold emphasisCode)
]

{ #category : 'tests' }
ClyItemDecorationTest >> testCritiqueRowHasTheIconOfItsSeverity [
	| critique browserItem item cell |
	critique := ReTrivialCritique for: ClyClass1FromP1Mock >> #tag1Method1 by: ReCodeCruftLeftInMethodsRule new.
	browserItem := ClyBrowserItem named: #critique with: critique.
	browserItem position: 1.
	critique class decorateBrowserItem: browserItem by: ClyCriticBrowserPlugin new.
	item := ClyDataSourceItem new browserItem: browserItem.
	cell := self cellOfItem: item decoratedBy: ClyCritiquesTableDecorator.
	self assert: cell allIconNames asArray equals: #( 'smallError' )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testDeprecatedIsStruckOut [
	| label |
	label := self labelOf: ClyClass1FromP1Mock decoratedBy: ClyDeprecatedItemTableDecorator.
	self assert: (label emphasis anyMask: TextEmphasis struckOut emphasisCode)
]

{ #category : 'tests' }
ClyItemDecorationTest >> testEmptyPackageHasTheEmptyPackageIcon [

	self assert: (self iconNamesOf: self package decoratedBy: ClyEmptyPackageTableDecorator) equals: #( #emptyPackage )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testFFIMethodHasItsIcon [

	self assert: (self iconNamesOfMethodDecoratedBy: ClyFFIMethodTableDecorator) equals: #( #recoverLostChanges )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testFlaggedMethodHasTheFlagIcon [

	self assert: (self iconNamesOfMethodDecoratedBy: ClyFlagMethodTableDecorator) equals: #( #flag )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testMethodUsingUndeclaredHasTheProblemColor [
	| cell |
	cell := self cellOfItem: self methodItem decoratedBy: ClyUndeclaredMethodTableDecorator.
	self assert: cell label color equals: (cell colorOfMeaning: #problem)
]

{ #category : 'tests' }
ClyItemDecorationTest >> testMethodWithHaltHasTheHaltIcon [

	self assert: (self iconNamesOfMethodDecoratedBy: ClyHaltMethodTableDecorator) equals: #( #halt )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testPackageHasThePackageIcon [

	self assert: (self iconNamesOf: self package decoratedBy: ClyPackageIconTableDecorator) equals: #( #package )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testPackageOfAProjectUsesFullIndentation [
	| cell |
	cell := self cellOf: self package decoratedBy: ClyProjectTableIndentationDecorator.
	self assert: cell usesFullIndentation
]

{ #category : 'tests' }
ClyItemDecorationTest >> testProjectHasTheColoredPackageIcon [

	self assert: (self iconNamesOf: self package decoratedBy: ClyProjectIconTableDecorator) equals: #( #packageColored )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testTraitMethodHasTheTraitIcon [

	self assert: (self iconNamesOfMethodDecoratedBy: ClyTraitMethodDecorator) equals: #( #trait )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testUncommentedClassHasTheUncommentedIcon [

	self assert: (self iconNamesOf: ClyClass1FromP1Mock decoratedBy: ClyUncommentedItemTableDecorator) equals: #( #uncommentedClass )
]
