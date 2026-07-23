using app.fashionWorld from '../db/fashionWorld';

service FashionWorld_SRV {
    entity Sections         as projection on fashionWorld.Section;
    entity Fashion_Types    as projection on fashionWorld.Fashion_Types;
    entity Fashion_Items    as projection on fashionWorld.Fashion_Items;
    entity srv_FashionWorld as projection on fashionWorld.YC_FaishonWorld;
}

// Header Info
annotate fashionWorld.Fashion_Items with @UI: {
    HeaderInfo: {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'Online Fashion Shop',
        TypeNamePlural: 'Online Fashion Shop',
        Title         : {Value: itemname},
        Description   : {Value: 'Online Fashion Shop'}
    }
};

// Line Item Info
annotate fashionWorld.Fashion_Items with @UI: {
    LineItem: [
        {Value: fashionType.section.name},
        {Value: fashionType.typename},
        {Value: itemname},
        {Value: brand},
        {Value: size},
        {Value: price},
        {Value: currency_code}
    ]
};

// Facets Info
annotate fashionWorld.Fashion_Items with @UI: {
    Facets: [{
        $Type : 'UI.CollectionFacet',
        Label : 'Fashion Details',
        Facets: [{
            $Type  : 'UI.ReferenceFacet',
            Target : '@UI.FieldGroup#ItemDetails'
        }]
    }]
};

// Field Group Info
annotate fashionWorld.Fashion_Items with @UI: {
    FieldGroup #ItemDetails: {
        Data: [
            {Value: fashionType_id},
            {Value: fashionType.typename},
            {Value: itemname},
            {Value: size},
            {Value: price}
        ]
    }
};
