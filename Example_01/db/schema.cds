namespace Myexpl.db;

entity Order{
    key   Id          : String;
          order_item  : String;
          order_price : Integer;
          status      : String;

}
entity Customer{
    key   Id : String;
          Name : String;
          Order : Association to  Order;
}

