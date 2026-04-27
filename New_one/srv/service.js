 const cds = require('@sap/cds');
const { SELECT,UPDATE,CREATE, where } = require('@sap/cds/lib/ql/cds-ql');

 module.exports = cds.service.impl(async function(req){
   const outerrequest = req;   
   const {Order} = this.entities;
   
   this.on('CREATE',Order,async(req)=>{
      const data = req.data;
      
      const res = await INSERT.into(Order).entries(data)
      console.log(res);

   })

      this.on('UPDATE',Order,async(req)=>{  

         try{
         const Id = req.data.Id;
         // const Id =data.Id;
         const Price = await SELECT.one.from(Order).where({Id});
         console.log(Price);
         
         const updated = Price.order_price + 5000;
         console.log(updated);
         
         const result = await UPDATE(Order).
         set({order_price:updated}).where({Id})

         return result;
         }

         catch(err){
            return req.error(err.message)
         }

      });
      this.on('READ',Order,async(req)=>{
         // const data = req.data;
         // const status = data.status;

         // if(!status){
         //    return  req.err(400,"status is not defined");
         // }

         const result = await SELECT.from(Order).where({status : "approved"})      
         return result;
      })
      this.on('READ',Order,async(req)=>{
         // const data = req.data;

         const result = await SELECT.from(Order).where({status : {'<' : 5000}});
         console.log(result);
         
         return result;
      })
      // this.on('READ',Order,async(req)=>{
      //    const res = await SELECT.from(Order).where({order_price : {'>': 5000}});
      //    return res;
      //    console.log(res);  
      // });
      
      });

    // const  {Students,Courses} = this.entities
    // ;
    // this.before('CREATE',Students,async(req)=>{
    //     const data = req.target.data;
    //     console.log(data);

    //     // const result = await INSERT.into(Students).entries(Id);
    //     // console.log(result);
        
    //     const result = await SELECT.one.from(Students).where({Name : bala});
    //     console.log(result);
        
    //     return result;
    // });

    // // this.on('READ',Courses,as)


//  });