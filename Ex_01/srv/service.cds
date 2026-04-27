using{Ex01.db as db}from'../db/schema';

@impl : './service_1.js'
service Ex01API{
    entity Order as projection on db.Order;
}