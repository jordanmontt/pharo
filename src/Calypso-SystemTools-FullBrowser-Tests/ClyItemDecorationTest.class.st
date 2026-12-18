Class {
	#name : 'ClyItemDecorationTest',
	#superclass : 'TestCase',
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'helpers' }
ClyItemDecorationTest >> browserItemOf: anObject [

	^ ClyBrowserItem named: anObject name with: anObject
]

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
ClyItemDecorationTest >> cellOfCritiqueRow: aCritique [
	"Critiques are listed under the code, by the critic decorator of the editor"

	| browserItem |
	browserItem := ClyBrowserItem named: #critique with: aCritique.
	aCritique class decorateBrowserItem: browserItem by: ClyCriticBrowserPlugin new.
	^ self cellOfRow: browserItem in: ClyCriticDecorator new decoratedBy: ClyCommandBasedTableDecorator
]

{ #category : 'helpers' }
ClyItemDecorationTest >> cellOfItem: aDataSourceItem decoratedBy: aDecorator [

	| cell |
	cell := ClyRecordingItemCellMorph new.
	aDecorator decorateMainTableCell: cell of: aDataSourceItem.
	^ cell
]

{ #category : 'helpers' }
ClyItemDecorationTest >> cellOfRow: aBrowserItem in: aBrowser decoratedBy: aDecorator [
	"Buttons run commands, so their decorators need the context of the row, as a browser gives it"

	| item context cell |
	item := ClyDataSourceItem new browserItem: aBrowserItem.
	context := ClySelectionContextDeclaration selectContextOfSingleItem: item for: aBrowser.
	cell := ClyRecordingItemCellMorph new.
	aDecorator decorateMainTableCell: cell inContext: context.
	^ cell
]

{ #category : 'helpers' }
ClyItemDecorationTest >> cellOfRow: aBrowserItem inContextDecoratedBy: aDecorator [

	^ self cellOfRow: aBrowserItem in: ClyFullBrowserMorph new decoratedBy: aDecorator
]

{ #category : 'helpers' }
ClyItemDecorationTest >> commandClassOf: aButtonMorph [

	^ aButtonMorph target command class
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
ClyItemDecorationTest >> testBrokenCritiqueRowHasTheExceptionIconAndTheDebugButton [
	| brokenCritique cell buttons |
	brokenCritique := [ Error signal: 'A rule failed' ]
		on: Error
		do: [ :error | ReExceptionProperty for: ClyClass1FromP1Mock >> #tag1Method1 with: error ].
	cell := self cellOfCritiqueRow: brokenCritique.
	buttons := cell extraToolMorphs collect: [ :each | self commandClassOf: each ].
	self assert: cell allIconNames asArray equals: #( #exception ).
	self assert: buttons asArray equals: { ClyDebugBrokenCritiqueCommand }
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
ClyItemDecorationTest >> testClassHasTheClassSideLinkInFront [
	| cell |
	cell := self cellOfRow: (self browserItemOf: ClyClass1FromP1Mock) inContextDecoratedBy: ClyClassSideLinkTableDecorator.
	self assert: (self commandClassOf: cell definitionMorph) equals: ClySwitchToClassSideCommand
]

{ #category : 'tests' }
ClyItemDecorationTest >> testClassSideIsBold [
	| label |
	label := self labelOf: ClyClass1FromP1Mock decoratedBy: ClyClassSideBoldTableDecorator.
	self assert: (label emphasis anyMask: TextEmphasis bold emphasisCode)
]

{ #category : 'tests' }
ClyItemDecorationTest >> testClassSideLinkHasItsHelp [
	| cell |
	cell := self cellOfRow: (self browserItemOf: ClyClass1FromP1Mock) inContextDecoratedBy: ClyClassSideLinkTableDecorator.
	self assert: cell definitionMorph balloonText equals: 'Switch to the class side'
]

{ #category : 'tests' }
ClyItemDecorationTest >> testCritiqueButtonHelpIsTheDescriptionOfItsCommand [
	| critique cell helps |
	critique := ReTrivialCritique for: ClyClass1FromP1Mock >> #tag1Method1 by: ReCodeCruftLeftInMethodsRule new.
	cell := self cellOfCritiqueRow: critique.
	helps := cell extraToolMorphs collect: [ :each | each balloonText ].
	self assert: helps asArray equals: { ClyBanCritiqueRuleCommand new description. ClyShowCritiqueDetailsCommand new description }
]

{ #category : 'tests' }
ClyItemDecorationTest >> testCritiqueRowHasItsButtonsAfterTheName [
	| critique cell buttons |
	critique := ReTrivialCritique for: ClyClass1FromP1Mock >> #tag1Method1 by: ReCodeCruftLeftInMethodsRule new.
	cell := self cellOfCritiqueRow: critique.
	buttons := cell extraToolMorphs collect: [ :each | self commandClassOf: each ].
	self assert: cell definitionMorph isNil.
	self assert: buttons asArray equals: { ClyBanCritiqueRuleCommand. ClyShowCritiqueDetailsCommand }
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
ClyItemDecorationTest >> testOverridingAndOverriddenMethodHasBothArrowsInFront [
	| browserItem cell arrowsFromTop |
	browserItem := self browserItemOf: ClyClass1FromP1Mock >> #tag1Method1.
	browserItem markWith: ClyOverriddenMethodTag.
	browserItem markWith: ClyOverridingMethodTag.
	cell := self cellOfRow: browserItem inContextDecoratedBy: ClyOverriddenMethodTableDecorator.
	arrowsFromTop := cell definitionMorph submorphs collect: [ :each | self commandClassOf: each ].
	self assert: arrowsFromTop asArray equals: { ClyShowOverriddenMethodsCommand. ClyShowOverridingMethodsCommand }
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
ClyItemDecorationTest >> testPackageWithTestsHasNoRunButton [
	| package browserItem cell |
	package := ClyTestedClassMockTest package.
	browserItem := self browserItemOf: package.
	ClySUnitEnvironmentPlugin new decorateBrowserItem: browserItem ofPackage: package.
	cell := self cellOfRow: browserItem inContextDecoratedBy: ClyCommandBasedTableDecorator.
	self assert: cell definitionMorph isNil
]

{ #category : 'tests' }
ClyItemDecorationTest >> testProjectHasTheColoredPackageIcon [

	self assert: (self iconNamesOf: self package decoratedBy: ClyProjectIconTableDecorator) equals: #( #packageColored )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testRunButtonHelpIsTheNameOfItsCommand [
	| method browserItem cell |
	method := ClyTestedClassMockTest >> #testOne.
	browserItem := self browserItemOf: method.
	ClySUnitEnvironmentPlugin new decorateBrowserItem: browserItem ofMethod: method.
	cell := self cellOfRow: browserItem inContextDecoratedBy: ClyCommandBasedTableDecorator.
	self assert: cell definitionMorph balloonText equals: ClyRunTestsFromMethodsCommand new name
]

{ #category : 'tests' }
ClyItemDecorationTest >> testTestCaseHasTheRunButtonInFront [
	| browserItem cell |
	browserItem := self browserItemOf: ClyTestedClassMockTest.
	ClySUnitEnvironmentPlugin new decorateBrowserItem: browserItem ofClass: ClyTestedClassMockTest.
	cell := self cellOfRow: browserItem inContextDecoratedBy: ClyCommandBasedTableDecorator.
	self assert: (self commandClassOf: cell definitionMorph) equals: ClyRunTestsFromClassesCommand
]

{ #category : 'tests' }
ClyItemDecorationTest >> testTestMethodHasTheRunButtonInFront [
	| method browserItem cell |
	method := ClyTestedClassMockTest >> #testOne.
	browserItem := self browserItemOf: method.
	ClySUnitEnvironmentPlugin new decorateBrowserItem: browserItem ofMethod: method.
	cell := self cellOfRow: browserItem inContextDecoratedBy: ClyCommandBasedTableDecorator.
	self assert: (self commandClassOf: cell definitionMorph) equals: ClyRunTestsFromMethodsCommand
]

{ #category : 'tests' }
ClyItemDecorationTest >> testTraitMethodHasTheTraitIcon [

	self assert: (self iconNamesOfMethodDecoratedBy: ClyTraitMethodDecorator) equals: #( #trait )
]

{ #category : 'tests' }
ClyItemDecorationTest >> testUncommentedClassHasTheUncommentedIcon [

	self assert: (self iconNamesOf: ClyClass1FromP1Mock decoratedBy: ClyUncommentedItemTableDecorator) equals: #( #uncommentedClass )
]
