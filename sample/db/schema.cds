namespace demo.db;

entity Emp{
   key Empid     : String;
    name   :String;
    role   :String;
    dept   :String;
    salary :Decimal(10,9);
}