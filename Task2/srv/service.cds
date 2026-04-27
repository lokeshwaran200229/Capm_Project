using { task2.db as db } from '../db/schema';
 
service VehicleService {
    @odata.draft.enabled
    entity Vehicles as projection on db.Vehicles;
    entity Dealers  as projection on db.Dealers;
    entity Orders   as projection on db.Orders;
    entity State as projection on db.State;


    entity VehicleID as select from Vehicles{ 
        vehicleID
    }
    entity stateID as select from State {
        stateID
    }

 
    // action approveVehicle(vehicleID : Integer) returns String;
    // action addVehicls(vehicles : array of Vehicles) returns String;
 
    // function getTotalOrderValue(vehicleID : Integer) returns Decimal(10,2);
 
}