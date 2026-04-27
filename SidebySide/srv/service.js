const cds = require('@sap/cds');
const { UPSERT } = require('@sap/cds/lib/ql/cds-ql');

module.exports=cds.service.impl(async function() {
    
    const{ A_AddressEmailAddress ,A_AddressEmail,Employe} = this.entities;

    const s4 = await cds.connect.to('API_BUSINESS_PARTNER');
    // const db = await cds.connect.to('db');

    // this.on('READ',A_AddressEmail,async(req)=>{

    //     console.log(req.query);

    //     const businesspartner = await s4.run(req.query);

    //     console.log(businesspartner);

    //     return businesspartner;
    // })
        //------------------------------------------------------------

        this.on('copyData',async(req)=>{

        console.log(req.query);

        const businesspartner2 = await s4.run(req.query);

        console.log(businesspartner2);
        // const NEWadd = 
        // console.log(NEWadd,'dataadded');
        
        

        await UPSERT.into('A_AddressEmail').entries({businesspartner2});
        return businesspartner2;
        
    });

    // this.on('')
});

