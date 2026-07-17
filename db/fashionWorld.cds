namespace app.fashionWorld;

using {Currency} from '@sap/cds/common';

type Flag : String(1) default 'Y' not null;

entity Section {
    key ID          : UUID;
        Name        : String(16);
        Description : String(64);
}

entity Fashion_Types {
    key ID          : UUID;
        section     : Association to Section;
        TypeName    : String(16);
        Description : String(64);
}

entity Fashion_Items {
    key ID           : UUID;
        fashionType : Association to Fashion_Types;
        ItemName     : String(16);
        brand        : String(16);
        size         : String(16);
        material     : String(16);
        Price        : String(16);
        currency     : Currency;
        isAvailable  : Flag;
}