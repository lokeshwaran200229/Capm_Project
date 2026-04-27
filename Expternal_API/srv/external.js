const cds = require('@sap/cds');
const axios =require('axios');

module.exports = service.cds.impl(async function(){
    
    this.on('get_info',async(req)=>{
        const {pincode} = req.data;

        if(!pincode){
            return req.error('pincode is invalid')
        }
        const url = 'https://nominatim.openstreetmap.org/search?q=600001&format=json'
        const response = await axios.get(url,{
            Headers : {
                  'User-Agent': 'SAP-CAP-Location-Service'
            }
        })
        console.log(response);
        console.log(req.data);
        

    })
    this.on('get_statedetails',async(req)=>{
        
    })
})