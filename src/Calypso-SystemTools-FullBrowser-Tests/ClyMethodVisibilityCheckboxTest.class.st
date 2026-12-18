"
I play the browser: the checkbox gives me the scope it restricts the methods to. ClyClass2FromP1Mock is the browsed class, and ClyClass1FromP1Mock is its superclass, like AthensTransformTest and TestCase.
"
Class {
	#name : 'ClyMethodVisibilityCheckboxTest',
	#superclass : 'TestCase',
	#instVars : [
		'restrictedScopes'
	],
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'helpers' }
ClyMethodVisibilityCheckboxTest >> checkboxShowing: aSuperclass in: aClassScope [

	| level |
	level := ClySuperclassVisibilityLevel of: aClassScope toShow: aSuperclass.
	^ ClyMethodVisibilityCheckbox for: (ClyFullBrowserMethodGroupContext for: self) level: level
]

{ #category : 'helpers' }
ClyMethodVisibilityCheckboxTest >> contextOfRowOf: aMethodGroup [
	"I am the browser of the context: the checkboxes give me the scopes to show"

	| item context |
	item := ClyDataSourceItem new browserItem: (ClyBrowserItem named: aMethodGroup name with: aMethodGroup).
	context := ClyFullBrowserMethodGroupContext for: self.
	context selectedItems: { item }.
	^ context
]

{ #category : 'browser' }
ClyMethodVisibilityCheckboxTest >> metaLevelScope [
	"A context of the full browser asks its browser which side of the classes it shows"

	^ ClyInstanceSideScope
]

{ #category : 'browser' }
ClyMethodVisibilityCheckboxTest >> restrictMethodVisibilityBy: aClassScope [

	restrictedScopes add: aClassScope
]

{ #category : 'helpers' }
ClyMethodVisibilityCheckboxTest >> scopeShowingMethodsOf: classes [

	^ ClyClassScope ofAll: classes in: ClyNavigationEnvironment currentImage
]

{ #category : 'running' }
ClyMethodVisibilityCheckboxTest >> setUp [

	super setUp.
	restrictedScopes := OrderedCollection new
]

{ #category : 'tests' }
ClyMethodVisibilityCheckboxTest >> testCheckingAgainChangesNothing [
	| checkbox |
	checkbox := self checkboxShowing: ClyClass1FromP1Mock in: (self scopeShowingMethodsOf: { ClySubclassN1OfClass1FromP1Mock. ClyClass1FromP1Mock }).
	checkbox checked: true.
	self assertEmpty: restrictedScopes
]

{ #category : 'tests' }
ClyMethodVisibilityCheckboxTest >> testCheckingShowsTheSuperclassMethods [
	"I play the browser of the checkbox: checkboxShowing:in: gives it a context whose browser is me, and the checkbox gives that context the scope to show. My restrictMethodVisibilityBy: keeps each scope it is given in restrictedScopes"

	| checkbox |
	checkbox := self checkboxShowing: ClyClass1FromP1Mock in: (self scopeShowingMethodsOf: { ClySubclassN1OfClass1FromP1Mock }).
	checkbox checked: true.
	self assert: restrictedScopes size equals: 1.
	self assert: (restrictedScopes first includesClass: ClyClass1FromP1Mock)
]

{ #category : 'tests' }
ClyMethodVisibilityCheckboxTest >> testInheritedMethodsRowHasACheckboxThatShowsThem [
	| group decoration |
	group := ClyInheritedMethodGroup withMethodsInheritedFrom: (self scopeShowingMethodsOf: { ClySubclassN1OfClass1FromP1Mock }).
	decoration := ClyRowDecoration new.
	group decorateTableCell: decoration inContext: (self contextOfRowOf: group).
	decoration extraCheckboxes first checked: true.
	self assert: (restrictedScopes first includesClass: ClyClass1FromP1Mock)
]

{ #category : 'tests' }
ClyMethodVisibilityCheckboxTest >> testIsCheckedWhenTheSuperclassMethodsAreShown [
	| checkbox |
	checkbox := self checkboxShowing: ClyClass1FromP1Mock in: (self scopeShowingMethodsOf: { ClySubclassN1OfClass1FromP1Mock. ClyClass1FromP1Mock }).
	self assert: checkbox isChecked
]

{ #category : 'tests' }
ClyMethodVisibilityCheckboxTest >> testIsNotCheckedWhenTheSuperclassMethodsAreHidden [
	| checkbox |
	checkbox := self checkboxShowing: ClyClass1FromP1Mock in: (self scopeShowingMethodsOf: { ClySubclassN1OfClass1FromP1Mock }).
	self deny: checkbox isChecked
]

{ #category : 'tests' }
ClyMethodVisibilityCheckboxTest >> testSuperclassRowHasACheckboxThatShowsItsMethods [
	| level decoration |
	level := ClySuperclassVisibilityLevel of: (self scopeShowingMethodsOf: { ClySubclassN1OfClass1FromP1Mock }) toShow: ClyClass1FromP1Mock.
	decoration := ClyRowDecoration new.
	level decorateMethodGroupTableCell: decoration inContext: (ClyFullBrowserMethodGroupContext for: self).
	decoration definitionCheckbox checked: true.
	self assert: (restrictedScopes first includesClass: ClyClass1FromP1Mock)
]

{ #category : 'tests' }
ClyMethodVisibilityCheckboxTest >> testUncheckingHidesTheSuperclassMethods [
	| checkbox |
	checkbox := self checkboxShowing: ClyClass1FromP1Mock in: (self scopeShowingMethodsOf: { ClySubclassN1OfClass1FromP1Mock. ClyClass1FromP1Mock }).
	checkbox checked: false.
	self assert: restrictedScopes size equals: 1.
	self deny: (restrictedScopes first includesClass: ClyClass1FromP1Mock)
]
