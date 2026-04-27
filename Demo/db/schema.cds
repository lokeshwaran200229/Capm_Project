namespace school.db;

entity Students {
   key sID       : String;
   name          : String;
   department    : String;

   junction :  Association to many StudentsCourse  on junction.sID = $self;
                  
}
entity Courses {
   key cID       : String;
   courseName    : String;
   credits       : Integer;

   junction : Association to many StudentsCourse on junction.cID=$self;
}
entity StudentsCourse {
   key sID    : Association to Students;
   key cID    : Association to Courses;
}



entity Employee{
   key empId : String;
    age : Integer;
    name : String;
    junction : Association to many EmployeProjects on junction.empId =$self;
}
entity projects{
   key proID : String;
    projectName : String;
    role : String;
    junction : Association to many EmployeProjects on junction.proID = $self;
}
entity EmployeProjects{
    key empId : Association to  Employee;
    key proID : Association to projects;
}


entity users{
    key uid : String;
    name : String;
    age : Integer;
    junction : Association to many userroll on junction.uid = $self;
}
entity roles{
    key rid : String;
    rolename : String;
    junction: Association to many userroll on junction.rid =$self ;
    
}
entity userroll{
    key uid : Association to users;
    key rid : Association to roles;
}



entity products {
    key Pid : String;
    name : String;
    price : Decimal(10,3);
    junction : Association to many supplyproducts on junction.Pid=$self ;

}
entity supplies{
    key Sid : String;
    city : String;
    junction : Association to many supplyproducts on junction.Sid=$self;
}
entity supplyproducts{
    key Pid : Association to products;
    key Sid : Association to supplies;
}