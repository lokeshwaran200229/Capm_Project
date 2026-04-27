namespace ExternalAPI.srv;

using{Demo1.db as db} from'../db/schema';

service ExternalAPI{

entity students as projection on db.students;
entity Courses as projection on db.Courses;
}