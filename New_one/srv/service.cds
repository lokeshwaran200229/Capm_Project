using { Newone.db as db } from '../db/schema';

service NewoneAPI{
    entity Order as projection on db.Order;
}
