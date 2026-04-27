using VehicleService as service from '../../srv/service';
annotate service.Vehicles with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'vehicleID',
                Value : vehicleID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'modelName',
                Value : modelName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'price',
                Value : price,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status',
                Value : status,
            },
            {
                $Type : 'UI.DataField',
                Label : 'OLDprice',
                Value : OLDprice,
            },
            {
                $Type : 'UI.DataField',
                Label : 'NEWprice',
                Value : NEWprice,
            },
            {
                $Type : 'UI.DataField',
                Label : 'CRNTprice',
                Value : CRNTprice,
            },
            {
                $Type : 'UI.DataField',
                Label : 'dealer_dealerID',
                Value : dealer_dealerID,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'vehicleID',
            Value : vehicleID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'mode_lName',
            Value : modelName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'price',
            Value : price,
        },
        {
            $Type : 'UI.DataField',
            Label : 'status',
            Value : status,
        },
        {
            $Type : 'UI.DataField',
            Label : 'OLDprice',
            Value : OLDprice,
        },
    ],
);

annotate service.Vehicles with {
    dealer @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Dealers',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : dealer_dealerID,
                ValueListProperty : 'dealerID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'dealerName',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'location',
            },
        ],
    }
};

