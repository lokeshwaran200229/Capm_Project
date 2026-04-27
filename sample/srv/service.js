const cds = require('@sap/cds');
const { where } = require('@sap/cds/lib/ql/cds-ql');
const SELECT = require('@sap/cds/lib/ql/SELECT');

module.exports = cds.service.impl(async function() {
    const { Emp } = this.entities;
    // console.log(demo);

    this.on("getAnnualSalary", async (req) => {
        
        const { Empid } = req.data;
        const employee = await SELECT.one.from(Emp).where({Empid : Empid});
        return employee.salary * 12;
    })

    // this.on('promotemployee',async function(req){
    //     const {Empid,newroll} = req.data
    //     const

    // })

    
    
})