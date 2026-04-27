namespace school.srv;
 
using { school.db as db}  from '../db/schema';

service schoolApi{
    entity student as projection on db.Students;
    entity courses as projection on db.Courses;
    entity StudentsCourse as projection on db.StudentsCourse;
    entity Employee as projection on db.Employee;
    entity project as projection on db.projects;
    entity EmployeeProject as projection on db.EmployeProjects;
    entity users as projection on db.users;
    entity roles as projection on db.roles;
    entity userroll as projection on db.userroll;
    entity products as projection on db.products;
    entity supplies as projection on db.supplies;
    entity supplyproducts as projection on db.supplyproducts;

}

