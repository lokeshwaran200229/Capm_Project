namespace studentCourse.db;

entity Students {
    key sId : Integer;
        name : String;
        age : Integer;
        junction : Association to many Enrollments on junction.student = $self;
}

entity Courses{
    key cId : Integer;
    title : String;
    price : Integer;
    junction : Association to many Enrollments on junction.course = $self;
} 

entity Enrollments {
    key student : Association to Students;
    key course : Association to Courses;
}