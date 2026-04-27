using {Exapmle02.db as db}from'../db/schema';

service Exapmle02API{
    entity Students as projection on db.Students;
    entity Courses as projection on db.Courses;
}