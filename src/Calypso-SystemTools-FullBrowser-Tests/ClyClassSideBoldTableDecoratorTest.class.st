Class {
	#name : 'ClyClassSideBoldTableDecoratorTest',
	#superclass : 'TestCase',
	#category : 'Calypso-SystemTools-FullBrowser-Tests',
	#package : 'Calypso-SystemTools-FullBrowser-Tests'
}

{ #category : 'helpers' }
ClyClassSideBoldTableDecoratorTest >> contextShowing: aMetaLevelScope [
	"I play the browser of the context: it asks me for my plugins and the side of the classes I show"

	| item context |
	item := ClyDataSourceItem new browserItem: (ClyMethod convertToCalypsoBrowserItem: ClyClass1FromP1Mock class >> #classSideMethodFromClass1).
	context := ClyFullBrowserMethodContext for: self.
	context selectedItems: { item }.
	context metaLevelScope: aMetaLevelScope.
	^ context
]

{ #category : 'browser' }
ClyClassSideBoldTableDecoratorTest >> hasPluginOf: aBrowserPluginClass [

	^ true
]

{ #category : 'browser' }
ClyClassSideBoldTableDecoratorTest >> metaLevelScope [

	^ ClyInstanceSideScope
]

{ #category : 'tests' }
ClyClassSideBoldTableDecoratorTest >> testDecoratesWhenTheClassSideIsShown [

	self assert: (ClyClassSideBoldTableDecorator wantsDecorateTableCellInContext: (self contextShowing: ClyClassSideScope))
]

{ #category : 'tests' }
ClyClassSideBoldTableDecoratorTest >> testDoesNotDecorateWhenTheInstanceSideIsShown [

	self deny: (ClyClassSideBoldTableDecorator wantsDecorateTableCellInContext: (self contextShowing: ClyInstanceSideScope))
]
