using studentCourse.db as db  from '../db/schema';


service studentService {

    entity student as projection on db.Students;
    entity course as projection on db.Courses;
    entity enrollment as projection on db.Enrollments;


    action insertData(Students : array of student, Courses : array of course) returns String;
    action insertStudents(Students : array of student) returns String;
    action insertCourses(course : array of course) returns String;
    action enroll(enrollInfo : enrollment) returns String;
    // action deleteRecords() returns String;

}