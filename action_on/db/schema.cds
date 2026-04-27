namespace showroom.db;

entity Vehicals{
    key vId : String;
    name : String;
    vnumer : String;
    model : String;
    price : Integer;
    junction : Association to many VehicalState on junction.Vehicals = $self ;
}

entity state{
    key RsId : String;
    sName : String;
    place : String;
    junction : Association to many VehicalState on junction.state=$self;
}

entity VehicalState{
    key Vehicals : Association to Vehicals;
    key state : Association to state;
}