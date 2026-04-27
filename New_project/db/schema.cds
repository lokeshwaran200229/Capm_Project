namespace Myapp.db;

type status : String enum{
     approved;
     pending;
     reject;

}

entity Students{
    key Id : String;
    Name   : String;
    Roll_no : Integer;
    Courses : Association to many Studcourse on Courses.Students =$self;
}
entity Courses{
    key Id : String;
    Course_name : String;
    Students : Association to many Studcourse on Students.Courses =$self;
}
entity Studcourse{
     Students : Association to Students;
     Courses : Association to Courses;

}
entity Order{
    key ID : String;
        Names : String;
        Amount : Integer;
        Status : status;
}