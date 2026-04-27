namespace service.srv;
using { API_BUSINESS_PARTNER as s4  } from './external/API_BUSINESS_PARTNER';
using {  External.db as db} from '../db/schema';

service Externlservice{

// entity A_AddressEmailAddress as projection on s4.A_AddressEmailAddress;
 entity A_AddressEmail as projection on db.A_AddressEmailAddress;
 entity Employe as projection on db.Employe;
 function copyData()returns A_AddressEmail 

 };