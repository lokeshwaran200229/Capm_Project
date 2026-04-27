
using {myapp.db as db }from '../db/schema';

service myappservice {
    entity States as projection on db.States;
   
       
}