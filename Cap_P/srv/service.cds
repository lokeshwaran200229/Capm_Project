using {my_pro.db as db}from'../db/schema';

service my_proAPI {
    entity Student as projection on db.Student;
    entity Coursess as projection on db.Coursess;
    // entity Studcourse as projection on db.studcourse;
}