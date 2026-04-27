namespace task2.db;

entity Dealers {
    key dealerId   : Integer;
        dealerName : String;
        stateId    : String;
        state : Association to States;
        vehicles   : Association to many Vehicles on vehicles.dealer = $self;
        customers  : Association to many Customers on customers.dealer = $self;
}

entity Customers {
    key customerId   : Integer;
        customerName : String;
        phn          : String(15);
        dealerId     : Integer;
        dealer       : Association to Dealers on dealer.dealerId = $self.dealerId;
}

entity Vehicles {
    key vehicleId  : String;
        // Vregno     : String;
        modelName  : String;
        cur_price  : Decimal(10, 2);
        old_price  : Decimal(10, 2);
        status     : String default'pending';
        dealer     : Association to Dealers;
        orders     : Association to many Orders on orders.vehicle = $self;
}

entity Orders {
    key orderId  : Integer;
        quantity : Integer;
        vehicle : Association to Vehicles;
}

entity Delivery {
    key deliveryId : Integer;
        status     : String;
        order  : Association to Orders;
        dealer : Association to Dealers;
}

entity States {
    key stateId   : Integer;
        stateName : String;
        stateCode : String;
        city      : String;
        pincode   : String;
        // District  : String;
}


view states_View as select from States {
    stateId,
    stateName
};

view vehicles_View as select from Vehicles {
    vehicleId,
    modelName,
    cur_price
};