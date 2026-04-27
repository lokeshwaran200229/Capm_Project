const cds = require('@sap/cds');
const { SELECT, INSERT, UPDATE, CREATE } = require('@sap/cds/lib/ql/cds-ql');

module.exports=cds.service.impl(async function(req){
   const {Order} = this.entities;

 this.on('CREATE',Order, async (req) => {
   const data = req.data;
  
 await INSERT.into(Order).entries(data)
 
  });
  this.on('READ',Order,async(req)=>{

    const result = await SELECT.from(Order).where({status : 'approved'});
    console.log(result);
    
    return result;

  });
  this.on('UPDATE',Order,async(req)=>{
     const Id= req.data.Id;

     const Price = await SELECT.one.from(Order).where({Id});

     const result = await UPDATE(Order).
     set({order_price : Price.order_price+5000 }).where({Id});
    
     return result;
  });

  this.on('READ',Order,async(req)=>{
    const data = req.data;

    const result = await SELECT.from(Order).where({status : "approved"});
    console.log( result );
    
  })
  this.before('CREATE',Order,async(req)=>{
    const data = req.data;
    if(!data === null || !data === ""){
      return('data is not found');
    }
   
  })

   });