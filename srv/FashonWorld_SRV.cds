using app.fashionWorld from '../db/fashionWorld';

service FashionWorld_SRV @(require: 'authenticated-user') {
    entity Sections @(restrict: [
        {
            grant: ['*'],
            to   : 'FashionWorldAdmin',

        },
        {
            grant: ['READ'],
            to   : 'FaishonWorldRead'
        }
    ])  as projection on fashionWorld.Sections;

    entity Fashion_Types @(restrict: [{
        grant: [
            'WRITE',
            'UPDATE',
            'DELETE',
        ],
        to   : 'FashionWorlditemA',
        WHERE: 'Fashion_Item = "item"'

    }]) as projection on fashionWorld.Fashion_Types;

    entity Fashion_Items @(restrict: [{
        grant: [
            'WRITE',
            'UPDATE',
            'DELETE',
        ],
        to   : 'FashionWorlditemB',
        WHERE: 'Fashion_Item = "item"'

    }]) as projection on fashionWorld.Fashion_Items;

    entity srv_FashionWorld @(restrict: [
        {
            grant: ['*'],
            to   : 'FashionWorldAdminW',

        },
        {
            grant: ['READ'],
            to   : 'FaishonWorldReadV'
        }
    ])  as projection on fashionWorld.YC_FaishonWorld;
}

// Header Info
annotate fashionWorld.Fashion_Items with @UI: {HeaderInfo: {
    $Type         : 'UI.HeaderInfoType',
    TypeName      : 'Online Fashion Shop',
    TypeNamePlural: 'Online Fashion Shop',
    Title         : {Value: itemname},
    Description   : {Value: 'Online Fashion Shop'}
}};

annotate fashionWorld.Fashion_Items with @UI: {SelectionFields: {
    fashionType_id,
    itemname,
    brand,
    size,
    price
}

};

// Line Item Info
annotate fashionWorld.Fashion_Items with @UI: {LineItem: [
    {Value: fashionType.section.name},
    {Value: fashionType.typename},
    {Value: itemname},
    {Value: brand},
    {Value: size},
    {Value: price},
    {Value: currency_code}
]};

// Facets Info
annotate fashionWorld.Fashion_Items with @UI: {Facets: [
    {
        $Type : 'UI.CollectionFacet',
        ID    : '1',
        Label : 'Fashion Type & Section',
        Facets: [{
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#TypeSection'
        }]
    },

    {
        $Type : 'UI.CollectionFacet',
        ID    : '2',
        Label : 'Fashion Item',
        Facets: [{
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#FItem'
        }]
    }
]};

// Field Group Info
annotate fashionWorld.Fashion_Items with @UI: {
    FieldGroup #ItemDetails: {Data: [
        {Value: fashionType_id},
        {Value: fashionType.typename},
        {Value: itemname},
        {Value: size},
        {Value: price}
    ]},

    FieldGroup #FItem      : {Data: [
        {Value: id},
        {Value: itemname},
        {Value: brand},
        {Value: material},
        {Value: size},
        {Value: price},
        {Value: currency},
        {Value: isAvailable}
    ]}
};
