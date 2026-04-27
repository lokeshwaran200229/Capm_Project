using showroom.db as db  from '../db/schema';

service showroomApi{
    entity vehical as projection on db.Vehicals;
    entity state as projection on db.state;

    action insertData(Vehicals : array of vehical, states : array of state ) returns String;
    action insertvehicals( Vehical:array of vehical ) returns String;
    action insertstste(state : array of state) returns String;
}
