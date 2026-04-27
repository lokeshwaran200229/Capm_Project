const cds  = require('@sap/cds');
const { INSERT } = require('@sap/cds/lib/ql/cds-ql');
module.exports = cds.service.impl(async function () {

    //students and courses
    const{ student, course, enrollments} = this.entities;

    //insert both data
    this.on('insertData', async (req) => {
        const {students, courses} = req.data;
        const tc = cds.tx(req);

        await tc.run(this.emit({ event :'insertStudents', data : { students }}));
        await tc.run(this.emit({ event :'insertCourses', data : { courses }}))
        
    });

    //insert students
    this.on('insertStudents', async (req) => {

        const { students } = req.data;
        await INSERT.into(students).entries(students);

        return `${students.length} students have been inserted!`;
    });

    //insert courses
    this.on('insertCourses', async (req) => {
        const { courses} = req.data;
        await INSERT.into(courses).entries(courses);
        return `${course.length} courses have been inserted!`;
    });

    //enrolling a course
    this.on('enroll', async (req) => {

        const { sId, cId } = req.data;

        await INSERT.into(enrollments).entries({student_sID : stu, course_sID : cour});

        return `succesfully!`;
    });

    // deleting all the records
    // this.on('deleteRecords', async (req) => {

    //     await DELETE.from(student);
    //     await DELETE.from(course);
    //     await DELETE.from(enrollments);

    //     return "All the records are deleted!";
    // })


});

// this.on('UPDATE','Vehcals',async(req)=>{
//     const vehicalID = req.data;

//     await INSERT.into(vehicalID).entity(vehical);

// })