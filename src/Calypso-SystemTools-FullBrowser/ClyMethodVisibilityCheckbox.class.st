"
I am the checkbox that shows or hides the methods of a superclass in the method pane of the full browser, without drawing it. I am checked when my visibility level is active. Checking or unchecking me gives the context of my row the class scope of my level, toggled, and the context gives it to its browser.

A row description holds me, and each UI draws me as its own checkbox.
"
Class {
	#name : 'ClyMethodVisibilityCheckbox',
	#superclass : 'Object',
	#instVars : [
		'visibilityLevel',
		'context'
	],
	#category : 'Calypso-SystemTools-FullBrowser-UI',
	#package : 'Calypso-SystemTools-FullBrowser',
	#tag : 'UI'
}

{ #category : 'instance creation' }
ClyMethodVisibilityCheckbox class >> for: anItemContext level: aMethodVisibilityLevel [
	^self new
		context: anItemContext;
		visibilityLevel: aMethodVisibilityLevel
]

{ #category : 'controlling' }
ClyMethodVisibilityCheckbox >> checked: aBoolean [

	| newScope |
	self isChecked == aBoolean ifTrue: [ ^self ].

	newScope := visibilityLevel toggleScope.
	newScope isBasedOnEmptyBasis ifFalse: [
		context restrictMethodVisibilityBy: newScope]
]

{ #category : 'initialization' }
ClyMethodVisibilityCheckbox >> context: anItemContext [
	context := anItemContext
]

{ #category : 'testing' }
ClyMethodVisibilityCheckbox >> isChecked [

	^visibilityLevel isActive
]

{ #category : 'initialization' }
ClyMethodVisibilityCheckbox >> visibilityLevel: anObject [
	visibilityLevel := anObject
]
