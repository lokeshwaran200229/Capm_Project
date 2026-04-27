using Vehicle.srv.VehicleAPI as service from '../../srv/service';
annotate service.Dealers with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'dealerId',
                Value : dealerId,
            },
            {
                $Type : 'UI.DataField',
                Label : 'dealerName',
                Value : dealerName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'stateId',
                Value : stateId,
            },
            {
                $Type : 'UI.DataField',
                Label : 'state_stateId',
                Value : state_stateId,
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
            Label : 'dealerId',
            Value : dealerId,
        },
        {
            $Type : 'UI.DataField',
            Label : 'dealerName',
            Value : dealerName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'stateId',
            Value : stateId,
        },
        {
            $Type : 'UI.DataField',
            Label : 'state_stateId',
            Value : state_stateId,
        },
    ],
);

annotate service.Dealers with {
    state @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'States',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : state_stateId,
                ValueListProperty : 'stateId',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'stateName',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'stateCode',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'city',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'pincode',
            },
        ],
    }
};

