namespace Demo1.db;

// entity enum{
//     name : String;
//     gender : String;
//     DOB : String;
//}
 entity students{
    key ID : String;
    Name : String;
    DOB : String;
    courseID : String;
    course : Association to many Courses on course.ID  = courseID ;

}
entity Courses{
   key ID : String;
    Fee : String;
    student : Association to students on student.ID = ID;

} 
entity Studentcourse{
    key SID : Association to students;
    key CID : Association to Courses;
}