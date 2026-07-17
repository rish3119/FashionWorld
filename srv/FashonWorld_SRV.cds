using app.fashionWorld from '../db/fashionWorld';

service FashionWorld_SRV {
    entity Sections as projection on fashionWorld.Section;
    entity Fashion_Types as projection on fashionWorld.Fashion_Types;
    entity Fashion_Items as projection on fashionWorld.Fashion_Items;
}