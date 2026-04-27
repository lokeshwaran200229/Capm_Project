namespace my_pro.db;

type Status : String enum{
    approved;
    pending ;
    reject;
}

entity Student  {
    key ID : String;
    name : String;
    Gender  : String;
    Course : Association to many studcourse on Course.Student=$self;   
    Status : Status;
}
entity Coursess {
    key ID : String;
    Course_name : String;
    price : Integer;
    Student :  Association to many studcourse on Student.Course=$self;
    
}
entity studcourse{
    key Student : Association to Student;
    key Course  : Association to Coursess;

}