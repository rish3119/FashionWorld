using app.fashionWorld as fashionWorld from '../db/fashionWorld';


service FashionWorld_SRV @(require: 'authenticated-user') {
    entity Sections @(restrict: [
        {
            grant: ['*'],
            to   : 'FashionWorldAdmin'
        },
        {
            grant: ['READ'],
            to   : 'FashionWorldRead'
        }
    ])  as projection on fashionWorld.Sections;

    entity Fashion_Types @(restrict: [{
        grant: [
            'WRITE',
            'UPDATE',
            'DELETE'
        ],
        to   : 'FashionWorldItemA'
    }]) as projection on fashionWorld.Fashion_Types;

    entity Fashion_Items @(restrict: [{
        grant: [
            'WRITE',
            'UPDATE',
            'DELETE'
        ],
        to   : 'FashionWorldItemB'
    }]) as projection on fashionWorld.Fashion_Items;

    entity srv_FashionWorld @(restrict: [
        {
            grant: ['*'],
            to   : 'FashionWorldAdminW'
        },
        {
            grant: ['READ'],
            to   : 'FashionWorldReadV'
        }
    ])  as projection on fashionWorld.YC_FaishonWorld;

}
@odarta.draft.enable
// Example annotation corrections
annotate fashionWorld.Fashion_Items with @UI: {
    HeaderInfo     : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'Online Fashion Shop',
        TypeNamePlural: 'Online Fashion Shop',
        Title         : {Value: itemname},
        Description   : {Value: 'Online Fashion Shop'}
    },
    SelectionFields: [
        fashionType_id,
        itemname,
        brand,
        size,
        price
    ],
    LineItem       : [
        {Value: fashionType.section.name},
        {Value: fashionType.typename},
        {Value: itemname},
        {Value: brand},
        {Value: size},
        {Value: price},
        {Value: currency_code}
    ]
};
