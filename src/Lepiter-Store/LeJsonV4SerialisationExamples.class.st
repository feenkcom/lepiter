Class {
	#name : #LeJsonV4SerialisationExamples,
	#superclass : #Object,
	#traits : 'TAssertable',
	#classTraits : 'TAssertable classTrait',
	#category : #'Lepiter-Store-Examples'
}

{ #category : #examples }
LeJsonV4SerialisationExamples >> bitmap [
	<gtExample>
	<return: #LeJsonV4SerialisationExamples>
	| original deserialized |
	original := Bitmap gtExampleIconBits.
	deserialized := LeJsonV4 uniqueInstance
			deserialize: (LeJsonV4 uniqueInstance serialize: original) readStream.
	self assert: deserialized class equals: original class.
	self assert: original equals: deserialized
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> byteArray [
	"ByteArray serialisation changed from storeString to base64Encoded.
	Confirm that both can be deserialised."

	<gtExample>
	<return: #LeJsonV4SerialisationExamples>
	| original serialized deserialized storeString |
	LeJsonV4 cleanUp.
	original := #[3 1 4 1 5].
	storeString := '{"__schema":"4.1","__type":"byteArray","byteArrayString":"#[3 1 4 1 5]"}'.
	deserialized := LeJsonV4 uniqueInstance deserialize: storeString readStream.
	self assert: deserialized class equals: ByteArray.
	self assert: original equals: deserialized.

	serialized := LeJsonV4 uniqueInstance serialize: original.
	deserialized := LeJsonV4 uniqueInstance deserialize: serialized readStream.
	self
		assert: serialized
		equals: '{"__schema":"4.1","__type":"byteArray","byteArrayString":"AwEEAQU="}'.
	self assert: deserialized class equals: ByteArray.
	self assert: original equals: deserialized
]

{ #category : #private }
LeJsonV4SerialisationExamples >> checkInstance: instance [
	"Check that the supplied object is the same after serialisation and deserialisation"
	| leJsonV4 deserialisedInstance |

	leJsonV4 := LeJsonV4 uniqueInstance.
	deserialisedInstance := leJsonV4 deserialize: (leJsonV4 serialize: instance) readStream.
	self assert: instance class identicalTo: deserialisedInstance class.
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> deSerializeAllImplementors [
	"Perform a basic check on all implementors of #leJsonV4Name that the basic serialisation / deserialisation doesn't raise an error and looks sensible"
	<gtExample>
	<return: #LeJsonV4SerialisationExamples>
	| allImplementors allClasses leJsonV4 clsCount testedCount |

	LeJsonV4 cleanUp.
	leJsonV4 := LeJsonV4 uniqueInstance.
	allImplementors := SystemNavigation default allImplementorsOf: #leJsonV4Name.
	allClasses := allImplementors
			flatCollect: [ :method | method methodClass instanceSide withAllSubclasses ]
			as: Set.
	allClasses addAll: leJsonV4 explicitClassesToMap.
	clsCount := allClasses size.
	testedCount := 0.
	(self class methods
		select: [ :method | method hasPragmaNamed: #leJsonV4ExcludedClasses ])
		do: [ :method | allClasses removeAll: (self perform: method selector) ].
	allClasses
		do: [ :cls | 
			((cls respondsTo: #leJsonV4Name) and: [ (cls perform: #leJsonV4Name) isNotNil ])
				ifTrue: [ cls deSerializeAllImplementorsInstances
						do: [ :instance | self checkInstance: instance ] ].
			testedCount := testedCount + 1 ]
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> durationSerialisation [
	"Demonstrate serialisation and reconstructing a {{gtClass:Duration}}."

	<gtExample>
	<return: #Duration>
	| duration serialised reconstructed |
	duration := 2.5 seconds.

	self assert: duration basicSeconds equals: 2.
	self assert: duration nanos equals: 500000000.

	serialised := LeJsonV4 default serialize: duration.
	reconstructed := LeJsonV4 default deserialize: serialised readStream.

	self assert: reconstructed basicSeconds equals: 2.
	self assert: reconstructed nanos equals: 500000000.

	^ reconstructed
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> form [
	<gtExample>
	<return: #LeJsonV4SerialisationExamples>
	| original deserialized |
	LeJsonV4 cleanUp.
	original := Form extent: 100 @ 100 depth: 32.
	original getCanvas fillRectangle: (0 @ 0 corner: 30 @ 30) color: Color red.
	original getCanvas fillRectangle: (10 @ 10 corner: 40 @ 40) color: Color green.
	original getCanvas fillRectangle: (20 @ 20 corner: 50 @ 50) color: Color blue.
	deserialized := LeJsonV4 uniqueInstance
			deserialize: (LeJsonV4 uniqueInstance serialize: original) readStream.
	self assert: deserialized class equals: Form.
	self assert: deserialized width equals: original width.
	self assert: deserialized height equals: original height.
	self assert: deserialized depth equals: original depth.
	self assert: deserialized offset equals: original offset.
	self assert: deserialized bits equals: original bits
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> fraction [
	<gtExample>
	<return: #LeJsonV4SerialisationExamples>
	| original deserialized |
	original := 4 / 3.
	deserialized := LeJsonV4 uniqueInstance
			deserialize: (LeJsonV4 uniqueInstance serialize: original) readStream.
	self assert: deserialized class equals: Fraction.
	self assert: original equals: deserialized
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> pageTypeLoadedAfterLepiterInitialization [
    <gtExample>
    <return: #String>
    | database factory pageTypeClass lookup json readType pageType serialized restored |

    database := LeDatabase new.
    LeJsonV4 uniqueInstance
        newReader;
        newWriter.

    factory := ClassFactoryForTestCase new.
    [
        pageTypeClass := factory make: [ :builder |
            builder superclass: LeNamedPageType ].
        pageTypeClass class
            compile: 'leJsonV4Name ^ self name asString'
            classified: #accessing.

        lookup := [
            database
                at: 'Example'
                ifAbsent: [ nil ]
                forPageType: pageTypeClass ].

        json := '{"pageType":{"__type":"', pageTypeClass name asString,
            '","title":"Example"}}'.
        readType := [
            (LeJsonV4 uniqueInstance deserialize: json readStream)
                at: 'pageType' ].

        "Neither the database nor the cached reader knows the new type."
        self should: lookup raise: KeyNotFound.
        self assert: readType value class equals: LeUnknownPageType.

        pageTypeClass updatePageTypes.

        "A missing page now answers the absent block."
        self assert: lookup value isNil.

        "The same JSON now resolves to the new page type."
        pageType := readType value.
        self assert: pageType class equals: pageTypeClass.
        self assert: pageType title equals: 'Example'.

        "The writer knows the new type too."
        serialized := LeJsonV4 uniqueInstance serialize: pageType.
        restored := LeJsonV4 uniqueInstance deserialize: serialized readStream.
        self assert: restored equals: pageType.
        ^ serialized
    ] ensure: [
        pageTypeClass ifNotNil: [
            LeDatabase allSubInstancesDo: [ :db |
                db pagesByType removeKey: pageTypeClass ifAbsent: [ ] ] ].
        factory cleanUp.
        LeJsonV4 cleanUp ]
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> point [
	<gtExample>
	<return: #LeJsonV4SerialisationExamples>
	| original deserialized |
	LeJsonV4 cleanUp.
	original := 4 @ 2.
	deserialized := LeJsonV4 uniqueInstance
			deserialize: (LeJsonV4 uniqueInstance serialize: original) readStream.
	self assert: deserialized class equals: Point.
	self assert: original equals: deserialized
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> scaledDecimal [
	<gtExample>
	<return: #LeJsonV4SerialisationExamples>
	| original deserialized |
	original := 1.2345s4.
	deserialized := LeJsonV4 uniqueInstance
			deserialize: (LeJsonV4 uniqueInstance serialize: original) readStream.
	self assert: deserialized class equals: ScaledDecimal.
	self assert: original equals: deserialized.
	self assert: deserialized scale equals: 4
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> unknownObjectForTesting [
	"Demonstrate serialisation and reconstructing an object that has an unknown object."

	<gtExample>
	<return: #Duration>
	| stringWithUnknownType reconstructed resolvedObject serialisedString |
	stringWithUnknownType := LeJsonV4 default serialize: (Dictionary new
		at: 'unknownKeyForTesting' put:(Dictionary new
			at: '__type' put: 'missingType';
			at: 'name' put: 'A Name';
			yourself);
		yourself).

	reconstructed := LeJsonV4 default deserialize: stringWithUnknownType readStream.
	resolvedObject := reconstructed at: 'unknownKeyForTesting'.

	self assert: resolvedObject class equals: LeUnknownObjectForTesting.
	self assert: resolvedObject unknownParsedObject map equals: (((GtStringContentDictionary new) add: ('name'->'A Name'); add: ('__type'->'missingType'); yourself)).
	
	serialisedString := LeJsonV4 default serialize: reconstructed.
	self assert: serialisedString equals: stringWithUnknownType.

	^ reconstructed
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> unknownPageType [
	"Demonstrate serialisation and reconstructing an unknown page type."

	<gtExample>
	<return: #Duration>
	| stringWithUnknownType reconstructed resolvedObject serialisedString |
	stringWithUnknownType := LeJsonV4 default serialize: (Dictionary new
		at: 'pageType' put:(Dictionary new
			at: '__type' put: 'missingPageType';
			at: 'name' put: 'A Name';
			yourself);
		yourself).

	reconstructed := LeJsonV4 default deserialize: stringWithUnknownType readStream.
	resolvedObject := reconstructed at: 'pageType'.

	self assert: resolvedObject class equals: LeUnknownPageType.
	self assert: resolvedObject map equals: (((GtStringContentDictionary new) 
		add: ('name'->'A Name'); 
		add: ('__type'->'missingPageType'); 
		yourself)).
	
	serialisedString := LeJsonV4 default serialize: reconstructed.
	self assert: serialisedString equals: stringWithUnknownType.

	^ reconstructed
]

{ #category : #examples }
LeJsonV4SerialisationExamples >> uuid [
	<gtExample>
	<return: #LeJsonV4SerialisationExamples>
	| original deserialized |
	original := UUID new.
	deserialized := LeJsonV4 uniqueInstance
			deserialize: (LeJsonV4 uniqueInstance serialize: original) readStream.
	self assert: deserialized class equals: UUID.
	self assert: original equals: deserialized
]
