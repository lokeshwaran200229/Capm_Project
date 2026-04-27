using { MY_app.db as db } from '../db/schema';
service MY_appAPI{
    entity Order as projection on db.Order;
    entity  Order_item as projection on db.Order_item;
}
