const cds = require('@sap/cds');

module.exports = cds.service.impl(async function(req){

    const{vehical,state,vehicalstate} = this.entities;

    // inserting the data in transcation 
    // binding the values like one data combains another data (or) rollback
    this.on('insertData',async(req)=>{
        const{vehicals, states}=req.data;
        const tc =cds.tx(req);
        // tranaction is the process of  triging  one action from another action by useing emit and send 

        await tc.run(this.emit({event:'insertvehicals' , data:{vehicals}}));
        await tc.run(this.emit({event:'insertstate' , data : {states}}));
        
        // thi.send we can use the  return keyword == i) this.send is call the hooks and it 
        //this.emit we canot use the return == ii) this.emit will call the 
    })
    
    //insert into vehical entity table
    this.on('insertvehicals' , async(req)=>{
        const { vehical } = req.data;
        await INSERT.into(vehical).entires(vehicals);
        return`${vehical.string} vehical details was updated`;
    })

    //insert into vehical table
    this.on('insertstate', async(req)=>{
        const{state} = req.data;
        await INSERT.into(state) , entires(states);
        return `${state.string} state was stored`;
    })
})