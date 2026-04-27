const cds = require('@sap/cds');

module.exports = cds.service.impl(async function(){
    const{Order} = this.entities;

    this.on('READ',Order,async(req)=>{
        
        const res = await SELECT.from(Order).where({Amount :{'<=':5000}});
        console.log(res)
        
        return res;
 
    })
})