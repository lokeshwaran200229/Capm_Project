namespace Vehicle.srv;

using { task2.db as db } from'../db/schema';

service VehicleAPI{

    entity Dealers as projection on db.Dealers;
    entity Customers as projection on db.Customers;
    entity Delivery as projection on db.Delivery;
    entity Orders as projection on db.Orders;
     //the capm will get confused which entity is association 
    @cds.redirection.target                            
    entity Vehicles as projection on db.Vehicles;
    @cds.redirection.target
    entity States as projection on db.States;

    entity states_View as projection on db.states_View;
    entity vehicles_View as projection on db.vehicles_View;

    function get_statedetails(state : String)returns String;

    

}