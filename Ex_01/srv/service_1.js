const cds = require('@sap/cds');
const { SELECT,UPDATE } = require('@sap/cds/lib/ql/cds-ql');

module.exports = cds.service.impl(async function(){
    const{Order} = this.entities;

    this.on('CREATE',Order,async(req)=>{  
        const data = req.data;

        await INSERT.into(Order).entries(data);

    });
    this.before('READ',Order,async(req)=>{
        const data = req.data;

        if(!data){
            return('data is not found');
        }
        const cur_Order_price = data.cur_Order_price;

        if(!cur_Order_price || cur_Order_price === ""){
            return('current price is not found')
        }
    })
    this.on('READ',Order,async(req)=>{
        const data = req.data;

        const res = await SELECT.from(Order).where({Status:'pending'});
        return res;
    });
    this.on('UPDATE',Order,async(req)=>{
        const ID = req.data.ID;
        
        const Price = await SELECT.one.from(Order).where({ID});
         
        const updateprice =Price.cur_Order_price+ 5000;
        console.log(updateprice);

        const result = await UPDATE(Order) 
        .set({old_Order_price : Price.cur_Order_price,
              cur_Order_price : updateprice})
        .where({ID});
                                               
        return result;    
                                         
    })
    
  
    
})