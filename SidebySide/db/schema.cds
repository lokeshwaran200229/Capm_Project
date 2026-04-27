namespace External.db;

using { API_BUSINESS_PARTNER as s4  } from '../srv/external/API_BUSINESS_PARTNER.csn';
//it convert to tabale during runtime in hana ,hana connect with many table 

  entity Employe{
   key EmpID : String;
    Ename : String;
    gender : String;
    AddressID : String

   
}
@cds.persistence.table
entity A_AddressEmailAddress as projection on s4.A_AddressEmailAddress{

   key EmailAddress,
    key Person ,
    key AddressID,
    email : Association to  one Employe on email.EmpID = AddressID
     
}
        
       

