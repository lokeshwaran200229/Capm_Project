namespace Emp.srv;

using  demo.db as db  from'../db/schema';

service demoApi{
    entity Emp as projection on db.Emp;
    function getAnnualSalary(Empid:String) returns Decimal(10, 2);
}