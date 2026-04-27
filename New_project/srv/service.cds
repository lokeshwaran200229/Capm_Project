using {Myapp.db as db}from'../db/schema';

service MyappAPI{
    entity Students as projection on db.Students;
    entity Courses as projection on db.Courses;
    entity Studcourse as projection on db.Studcourse;
    entity Order as projection on db.Order;
}