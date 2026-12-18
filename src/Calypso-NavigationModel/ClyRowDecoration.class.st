"
I describe how a row of a browser looks, without drawing it: what is in front of its name (an icon, buttons or a checkbox), the icons, buttons and checkboxes after it, the text, style and colour of the name, and the indentation of the row. Decorators fill me, and each UI (the Morphic table, a Spec pane) draws me.

In front of the name there is room for one thing: a new icon replaces the old one or the buttons, new buttons replace the icon, and a checkbox wins over both. Several buttons in front are shown one above the other, the first on top. After the name, the icons, then the buttons, then the checkboxes are shown, each in the order they were added; the styles add up. A decorator may replace the name with `text:`, for example with the full name of an inherited method; the last text wins. Each decorator adds its own icons, buttons and checkboxes after the name without knowing about the others, so they are lists, even where a row has only one today. A button is a `ClyRowButton`. A checkbox is any object that answers `isChecked` and `checked:`. The colour is a meaning, such as `#problem`, because each UI and theme picks its own colour for it: see `colorMeanings`.
"
Class {
	#name : 'ClyRowDecoration',
	#superclass : 'Object',
	#instVars : [
		'extraIconNames',
		'isBold',
		'isStruckOut',
		'isSmaller',
		'colorMeaning',
		'definitionIconName',
		'definitionCheckbox',
		'extraCheckboxes',
		'isItalic',
		'usesFullIndentation',
		'isFaded',
		'definitionButtons',
		'extraButtons',
		'text'
	],
	#category : 'Calypso-NavigationModel-Model',
	#package : 'Calypso-NavigationModel',
	#tag : 'Model'
}

{ #category : 'accessing' }
ClyRowDecoration class >> colorMeanings [
	"Each UI picks the colour of these meanings"

	^ #( #normal #computed #extension #problem #secondary )
]

{ #category : 'decorating' }
ClyRowDecoration >> addExtraButton: aRowButton [

	extraButtons add: aRowButton
]

{ #category : 'decorating' }
ClyRowDecoration >> addExtraCheckbox: aCheckbox [

	extraCheckboxes add: aCheckbox
]

{ #category : 'decorating' }
ClyRowDecoration >> addExtraIcon: iconName [

	extraIconNames add: iconName
]

{ #category : 'decorating' }
ClyRowDecoration >> beBold [

	isBold := true
]

{ #category : 'decorating' }
ClyRowDecoration >> beFaded [

	isFaded := true
]

{ #category : 'decorating' }
ClyRowDecoration >> beItalic [

	isItalic := true
]

{ #category : 'decorating' }
ClyRowDecoration >> beSmaller [

	isSmaller := true
]

{ #category : 'decorating' }
ClyRowDecoration >> beStruckOut [

	isStruckOut := true
]

{ #category : 'accessing' }
ClyRowDecoration >> colorMeaning [

	^ colorMeaning
]

{ #category : 'decorating' }
ClyRowDecoration >> colorMeaning: aMeaning [
	"aMeaning is one of the colorMeanings of my class"

	(self class colorMeanings includes: aMeaning) ifFalse: [ NotFound signalFor: aMeaning in: self class colorMeanings ].
	colorMeaning := aMeaning
]

{ #category : 'accessing' }
ClyRowDecoration >> definitionButtons [

	^ definitionButtons
]

{ #category : 'decorating' }
ClyRowDecoration >> definitionButtons: rowButtons [
	"They replace the icon. They are shown one above the other, the first on top"

	definitionButtons := rowButtons asArray.
	definitionIconName := self noIconName
]

{ #category : 'accessing' }
ClyRowDecoration >> definitionCheckbox [

	^ definitionCheckbox
]

{ #category : 'decorating' }
ClyRowDecoration >> definitionCheckbox: aCheckbox [
	"It wins over an icon"

	definitionCheckbox := aCheckbox
]

{ #category : 'decorating' }
ClyRowDecoration >> definitionIcon: iconName [
	"A new icon replaces the old one, and the buttons"

	definitionIconName := iconName.
	definitionButtons := #()
]

{ #category : 'accessing' }
ClyRowDecoration >> definitionIconName [

	^ definitionIconName
]

{ #category : 'accessing' }
ClyRowDecoration >> extraButtons [

	^ extraButtons
]

{ #category : 'accessing' }
ClyRowDecoration >> extraCheckboxes [

	^ extraCheckboxes
]

{ #category : 'accessing' }
ClyRowDecoration >> extraIconNames [

	^ extraIconNames
]

{ #category : 'accessing' }
ClyRowDecoration >> hasDefinitionButtons [

	^ definitionButtons isNotEmpty
]

{ #category : 'accessing' }
ClyRowDecoration >> hasDefinitionCheckbox [

	^ definitionCheckbox isNotNil
]

{ #category : 'accessing' }
ClyRowDecoration >> hasDefinitionIcon [

	^ definitionIconName ~= self noIconName
]

{ #category : 'accessing' }
ClyRowDecoration >> hasText [

	^ text isNotEmpty
]

{ #category : 'initialization' }
ClyRowDecoration >> initialize [

	super initialize.
	text := ''.
	definitionIconName := self noIconName.
	extraIconNames := OrderedCollection new.
	definitionButtons := #().
	extraCheckboxes := OrderedCollection new.
	extraButtons := OrderedCollection new.
	isBold := false.
	isItalic := false.
	isStruckOut := false.
	isFaded := false.
	isSmaller := false.
	usesFullIndentation := false.
	colorMeaning := #normal
]

{ #category : 'accessing' }
ClyRowDecoration >> isBold [

	^ isBold
]

{ #category : 'accessing' }
ClyRowDecoration >> isFaded [

	^ isFaded
]

{ #category : 'accessing' }
ClyRowDecoration >> isItalic [

	^ isItalic
]

{ #category : 'accessing' }
ClyRowDecoration >> isSmaller [

	^ isSmaller
]

{ #category : 'accessing' }
ClyRowDecoration >> isStruckOut [

	^ isStruckOut
]

{ #category : 'private' }
ClyRowDecoration >> noIconName [
	"Means that there is no icon"

	^ #noIcon
]

{ #category : 'accessing' }
ClyRowDecoration >> text [

	^ text
]

{ #category : 'decorating' }
ClyRowDecoration >> text: aString [
	"A new text replaces the old one"

	text := aString
]

{ #category : 'decorating' }
ClyRowDecoration >> useFullIndentation [
	"The row is indented from its left edge, not only its name"

	usesFullIndentation := true
]

{ #category : 'accessing' }
ClyRowDecoration >> usesFullIndentation [

	^ usesFullIndentation
]
