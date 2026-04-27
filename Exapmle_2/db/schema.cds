namespace Exapmle02.db;

// one to one 
// entity Students{
//     key ID     : String;
//         name   : String;
//         Age    : Integer;
//         Courses: Association to Courses;
// }
// entity Courses{
//     key ID          : String;
//         Course_name : String;
//         fees        : Integer;
//         Students    : Association to  Students;
// } 

// ------one to many---------
entity  Student{
     key Id :Integer;
       name :String;
      teach:Association to many Teacher on teach.stud=$self;

}
entity Teacher {
    key Id :Integer;
    name   :String;
    stud:Association to  Student ;// forgien

}
// =======many to many ===========

// entity Student {
//     key Id :Integer;
//      name  :String;
//  junction  :Association to many Junction on junction.stud=$self;
// }

// entity Course{
//     key Id :Integer;
//     name   :String;
//  junction  :Association to many Junction on junction.cour=$self;
// }

// entity Junction {
//     key stud :Association to Student;
//     key cour :Association to Course;
// }


entity Studentss{
    key ID : String;
        Name : String;
        Gender : String;
        Course : Association to Coursess;

}
entity Coursess{
    key C_ID :String;
        Co_Name : String;
        Co_code : Integer;
        Studentss : Association to many Studentss on Studentss.Course=$self;
        teach     : Association to many Teacher;
}
entity Teachers{
    key T_ID : String;
        Dept : String;
        Course : Association to many Coursess;
}
// entity junction{

// }

entity Studentes{
    key ID : String;
        Name : String;
        Age  : Integer;
        Course : Association  to many Coursesss on Course.Student= ID;
}
entity Coursesss{
    key ID : String;
        Course_name : String;
        Course_price : String;
        Student : Association to Studentes;
}