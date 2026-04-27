using{Myexpl.db as db}from'../db/schema';

service MyexplAPI{
    entity Order as projection on db.Order;
    entity Customer as projection on db.Customer;
}