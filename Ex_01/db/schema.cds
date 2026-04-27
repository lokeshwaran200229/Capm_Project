namespace Ex01.db;
   
type status : String enum{
    approved;
    pending;
    reject;
}
 
 entity Order{ 
    key ID : String;
        Order_Name : String;
        Order_item : String;
        old_Order_price:Integer;
        cur_Order_price:Integer;
        Cus_name   : String;   
        Status : status; 
     
}