Class {
	#name : 'ClyRowDecorationTest',
	#superclass : 'TestCase',
	#instVars : [
		'decoration'
	],
	#category : 'Calypso-NavigationModel-Tests',
	#package : 'Calypso-NavigationModel-Tests'
}

{ #category : 'helpers' }
ClyRowDecorationTest >> buttonWithIcon: iconName [

	^ ClyRowButton iconName: iconName help: 'Help' activator: Object new
]

{ #category : 'checkbox' }
ClyRowDecorationTest >> checked: aBoolean [
]

{ #category : 'checkbox' }
ClyRowDecorationTest >> isChecked [

	^ false
]

{ #category : 'running' }
ClyRowDecorationTest >> setUp [

	super setUp.
	decoration := ClyRowDecoration new
]

{ #category : 'tests' }
ClyRowDecorationTest >> testDefinitionButtonsReplaceTheIcon [
	| up down |
	up := self buttonWithIcon: #arrowUp.
	down := self buttonWithIcon: #arrowDown.
	decoration definitionIcon: #flag.
	decoration definitionButtons: { up. down }.
	self deny: decoration hasDefinitionIcon.
	self assert: decoration hasDefinitionButtons.
	self assert: decoration definitionButtons asArray equals: { up. down }
]

{ #category : 'tests' }
ClyRowDecorationTest >> testExtraButtonsAreAllKeptInOrder [
	| ban details |
	ban := self buttonWithIcon: #smallCancel.
	details := self buttonWithIcon: #smallQuestion.
	decoration addExtraButton: ban.
	decoration addExtraButton: details.
	self assert: decoration extraButtons asArray equals: { ban. details }
]

{ #category : 'tests' }
ClyRowDecorationTest >> testExtraIconsAreAllKeptInOrder [

	decoration addExtraIcon: #hierarchy.
	decoration addExtraIcon: #trait.
	self assert: decoration extraIconNames asArray equals: #( #hierarchy #trait )
]

{ #category : 'tests' }
ClyRowDecorationTest >> testKeepsItsText [

	decoration text: 'printOn: (Object)'.
	self assert: decoration hasText.
	self assert: decoration text equals: 'printOn: (Object)'
]

{ #category : 'tests' }
ClyRowDecorationTest >> testKeepsTheDefinitionCheckbox [

	decoration definitionCheckbox: self.
	self assert: decoration hasDefinitionCheckbox.
	self assert: decoration definitionCheckbox identicalTo: self
]

{ #category : 'tests' }
ClyRowDecorationTest >> testKeepsTheExtraCheckboxes [

	decoration addExtraCheckbox: self.
	self assert: decoration extraCheckboxes asArray equals: { self }
]

{ #category : 'tests' }
ClyRowDecorationTest >> testKeepsTheFullIndentation [

	decoration useFullIndentation.
	self assert: decoration usesFullIndentation
]

{ #category : 'tests' }
ClyRowDecorationTest >> testLastColorMeaningWins [

	decoration colorMeaning: #computed.
	decoration colorMeaning: #problem.
	self assert: decoration colorMeaning equals: #problem
]

{ #category : 'tests' }
ClyRowDecorationTest >> testLastDefinitionIconWins [

	decoration definitionIcon: #flag.
	decoration definitionIcon: #smallDebug.
	self assert: decoration hasDefinitionIcon.
	self assert: decoration definitionIconName equals: #smallDebug
]

{ #category : 'tests' }
ClyRowDecorationTest >> testNewDecorationIsPlain [

	self deny: decoration hasText.
	self deny: decoration hasDefinitionIcon.
	self deny: decoration hasDefinitionCheckbox.
	self deny: decoration hasDefinitionButtons.
	self assertEmpty: decoration extraIconNames.
	self assertEmpty: decoration extraCheckboxes.
	self assertEmpty: decoration extraButtons.
	self deny: decoration isBold.
	self deny: decoration isItalic.
	self deny: decoration isStruckOut.
	self deny: decoration isFaded.
	self deny: decoration isSmaller.
	self deny: decoration usesFullIndentation.
	self assert: decoration colorMeaning equals: #normal
]

{ #category : 'tests' }
ClyRowDecorationTest >> testNewIconReplacesTheDefinitionButtons [

	decoration definitionButtons: { self buttonWithIcon: #arrowUp }.
	decoration definitionIcon: #flag.
	self deny: decoration hasDefinitionButtons.
	self assert: decoration definitionIconName equals: #flag
]

{ #category : 'tests' }
ClyRowDecorationTest >> testNewTextReplacesTheOldOne [

	decoration text: 'printOn: (Object)'.
	decoration text: 'printOn: (Morph)'.
	self assert: decoration text equals: 'printOn: (Morph)'
]

{ #category : 'tests' }
ClyRowDecorationTest >> testStylesAddUp [

	decoration beBold.
	decoration beItalic.
	decoration beStruckOut.
	decoration beFaded.
	decoration beSmaller.
	self assert: decoration isBold.
	self assert: decoration isItalic.
	self assert: decoration isStruckOut.
	self assert: decoration isFaded.
	self assert: decoration isSmaller
]

{ #category : 'tests' }
ClyRowDecorationTest >> testUnknownColorMeaningFails [

	self should: [ decoration colorMeaning: #problme ] raise: NotFound
]
