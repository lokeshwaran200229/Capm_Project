const cds = require('@sap/cds');

module.exports = cds.service.impl(async function(){
    const {Student} = this.entities;

    this.on('CREATE',Student,async(req)=>{
        const data = req.data;

        const res=await INSERT.into(Student).entries(data)
        console.log(res);
    });

    this.on('READ',Student,async(req)=>{
        const data=req.data;

        const result = await SELECT.from(Student).where({Status : "approved"});
        console.log(result);
        return result;
        
    })
})
