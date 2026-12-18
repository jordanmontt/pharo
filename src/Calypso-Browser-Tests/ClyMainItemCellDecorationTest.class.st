Class {
	#name : 'ClyMainItemCellDecorationTest',
	#superclass : 'TestCase',
	#instVars : [
		'cell',
		'decoration'
	],
	#category : 'Calypso-Browser-Tests',
	#package : 'Calypso-Browser-Tests'
}

{ #category : 'helpers' }
ClyMainItemCellDecorationTest >> buttonRunning: anActivator [

	^ ClyRowButton iconName: #testGreen help: 'Run the tests' activator: anActivator
]

{ #category : 'helpers' }
ClyMainItemCellDecorationTest >> checkboxIn: aMorph [
	| checkboxes |
	checkboxes := aMorph allMorphs select: [ :each | each class = CheckboxMorph ].
	self assert: checkboxes size equals: 1.
	^ checkboxes first
]

{ #category : 'checkbox' }
ClyMainItemCellDecorationTest >> checked: aBoolean [
]

{ #category : 'helpers' }
ClyMainItemCellDecorationTest >> colorShownFor: aMeaning [
	| decoratedCell |
	decoratedCell := ClyRecordingItemCellMorph new.
	decoratedCell showDecoration: (ClyRowDecoration new colorMeaning: aMeaning; yourself).
	^ decoratedCell label color
]

{ #category : 'checkbox' }
ClyMainItemCellDecorationTest >> isChecked [

	^ false
]

{ #category : 'running' }
ClyMainItemCellDecorationTest >> setUp [

	super setUp.
	cell := ClyRecordingItemCellMorph new.
	decoration := ClyRowDecoration new
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testDefinitionCheckboxReplacesTheIcon [

	decoration definitionIcon: #flag.
	decoration definitionCheckbox: self.
	cell showDecoration: decoration.
	self assertEmpty: cell allIconNames.
	self assert: (self checkboxIn: cell definitionMorph) model identicalTo: self
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testKeepsTheNameWithoutText [

	cell label contents: 'printOn:'.
	cell showDecoration: decoration.
	self assert: cell label contents equals: 'printOn:'
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testKnowsTheColorOfEveryMeaning [

	ClyRowDecoration colorMeanings do: [ :each |
		self shouldnt: [ self colorShownFor: each ] raise: KeyNotFound ]
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testPlainDecorationChangesNothing [
	| labelColor |
	labelColor := cell label color.
	cell showDecoration: decoration.
	self assertEmpty: cell allIconNames.
	self assert: cell label emphasis equals: 0.
	self assert: cell label color equals: labelColor
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsBoldAndStruckOut [

	decoration beBold.
	decoration beStruckOut.
	cell showDecoration: decoration.
	self assert: (cell label emphasis anyMask: TextEmphasis bold emphasisCode).
	self assert: (cell label emphasis anyMask: TextEmphasis struckOut emphasisCode)
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsFaded [
	| color |
	color := cell label color.
	decoration beFaded.
	cell showDecoration: decoration.
	self assert: cell label color equals: (cell fadedColorOf: color)
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsItalic [

	decoration beItalic.
	cell showDecoration: decoration.
	self assert: (cell label emphasis anyMask: TextEmphasis italic emphasisCode)
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsSeveralDefinitionButtonsFirstOnTop [
	| firstActivator secondActivator activatorsFromTop |
	firstActivator := Object new.
	secondActivator := Object new.
	decoration definitionButtons: { self buttonRunning: firstActivator. self buttonRunning: secondActivator }.
	cell showDecoration: decoration.
	activatorsFromTop := cell definitionMorph submorphs collect: [ :each | each target ].
	self assert: activatorsFromTop asArray equals: { firstActivator. secondActivator }
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsSeveralDefinitionButtonsInAColumn [
	| buttons |
	decoration definitionButtons: { self buttonRunning: Object new. self buttonRunning: Object new }.
	cell showDecoration: decoration.
	buttons := cell definitionMorph.
	self assert: buttons listDirection equals: #topToBottom
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsSmaller [
	| pointSize |
	pointSize := cell label font pointSize.
	decoration beSmaller.
	cell showDecoration: decoration.
	self assert: cell label font pointSize equals: pointSize - 1
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsTheColorOfEachMeaning [

	self assert: (self colorShownFor: #computed) equals: cell theme calypsoFrozenItemColor.
	self assert: (self colorShownFor: #extension) equals: cell theme classExtensionColor.
	self assert: (self colorShownFor: #problem) equals: Color red.
	self assert: (self colorShownFor: #secondary) equals: Color gray
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsTheDefinitionButton [
	| activator button |
	activator := Object new.
	decoration definitionButtons: { self buttonRunning: activator }.
	cell showDecoration: decoration.
	button := cell definitionMorph.
	self assert: button target identicalTo: activator.
	self assert: button actionSelector equals: #executeCommand.
	self assert: button balloonText equals: 'Run the tests'
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsTheDefinitionCheckbox [

	decoration definitionCheckbox: self.
	cell showDecoration: decoration.
	self assert: (self checkboxIn: cell definitionMorph) model identicalTo: self
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsTheDefinitionIcon [

	decoration definitionIcon: #flag.
	cell showDecoration: decoration.
	self assert: cell allIconNames asArray equals: #( #flag )
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsTheExtraButtonsBetweenTheExtraIconsAndTheCheckboxes [
	| activator |
	activator := Object new.
	decoration addExtraCheckbox: self.
	decoration addExtraButton: (self buttonRunning: activator).
	decoration addExtraIcon: #hierarchy.
	cell showDecoration: decoration.
	self assert: cell allIconNames asArray equals: #( #hierarchy ).
	self assert: cell extraToolMorphs size equals: 3.
	self assert: cell extraToolMorphs second target identicalTo: activator.
	self assert: (self checkboxIn: cell extraToolMorphs last) model identicalTo: self
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsTheExtraCheckboxesAfterTheExtraIcons [

	decoration addExtraCheckbox: self.
	decoration addExtraIcon: #hierarchy.
	cell showDecoration: decoration.
	self assert: cell allIconNames asArray equals: #( #hierarchy ).
	self assert: (self checkboxIn: cell extraToolMorphs last) model identicalTo: self
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsTheExtraIconsInOrder [

	decoration addExtraIcon: #hierarchy.
	decoration addExtraIcon: #trait.
	cell showDecoration: decoration.
	self assert: cell allIconNames asArray equals: #( #hierarchy #trait )
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsTheFullIndentation [

	decoration useFullIndentation.
	cell showDecoration: decoration.
	self assert: cell usesFullIndentation
]

{ #category : 'tests' }
ClyMainItemCellDecorationTest >> testShowsTheText [

	decoration text: 'printOn: (Object)'.
	cell showDecoration: decoration.
	self assert: cell label contents equals: 'printOn: (Object)'
]
