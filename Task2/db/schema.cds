namespace task2.db;
 
entity Dealers {
    key dealerID   : String;
        dealerName : String;
        location   : String;
        vehicles   : Association to many Vehicles on vehicles.dealer = $self;
}

entity Vehicles {
    key vehicleID  : String;
        modelName  : String;
        price      : Decimal(10,2);
        status     : String default 'pending';
        OLDprice   : Integer;
        NEWprice   : Integer;
        CRNTprice  : Integer;
        // State      : Composition of one State;
        dealer     : Association to Dealers;
        orders     : Composition of many Orders on orders.vehicle = $self;
}
 
entity Orders {
    key orderID    : Integer;
        quantity   : Integer;
 
        vehicle    : Association to Vehicles;
}
entity State{
    key stateID : String;
    stateName : String;
    stateCode : String;
}
 