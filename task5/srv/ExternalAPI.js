const cds =require('@sap/cds');

module.exports=cds.service.impl(async function(){
    const { A_ServiceOrderConfirmation} = this.entites;

    const s4 = await cds.connect.to('API_SERVICE_ORDER_SRV');

    this.on('READ',A_ServiceOrderConfirmation,async(req)=>{
        console.log(req.query);

        const serviceorder = await s4.run(req.query)
        console.log(serviceorder);
        return serviceorder;
        
        
    })
    
})