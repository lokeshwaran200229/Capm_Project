namespace myapp.db;
using { cuid } from '@sap/cds/common';

entity States : cuid {
    stateName : localized String ;
    stateCode : String;
    city      : String;
    pincode   : String;
    ConNAme   : localized String ;
}