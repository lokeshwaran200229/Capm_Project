const cds = require('@sap/cds');
const axios = require('axios');
// const { response } = require("express");

module.exports=cds.service.impl(function(){
    this.on('get_location',async (req)=> {
 
        const {pincode} = req.data;
 
        if(!pincode){
            return req.error('pincode was invalide');
        }
        const url =`https://nominatim.openstreetmap.org/search?q=${pincode}&format=json&addressdetails=1&limit=1`;
          const response = await axios.get(url, {
                headers: {
                    'User-Agent': 'SAP-CAP-Location-Service'
                }
                
             })
             const result = response.data.map(loc=>({
                name: loc.address.city,
                latitude : loc.lat,
                longitude : loc.lon
             }))
             return result;

        // console.log(response);
        console.log(response.data) 
 
    });
    this.on('get_statedetails', async (req) => {
        const { state } = req.data
        if (!state) {
            return req.error(400, 'statename required')
        }
        try {
            const response = await axios.get(`http://api.geonames.org/searchJSON?q=${state}&maxRows=1&featureCode=ADM1&username=geoapiss`)
            const data = response.data
            if (!data) {
                return req.error(404, 'State not found')
            }
 
            console.log(data);

            const geonamedetails = data.geonames
            
            const id = geonamedetails[0].geonameId

            const responses = await axios.get(`http://api.geonames.org/childrenJSON?geonameId=${id}&username=geoapiss`)
            const datas = responses.data.geonames
 
            if (!datas) {
                return req.error(404, 'invalid data')
            }
            // return responses.data;
            return datas.map(loc => ({
                name: loc.name,
                latitude: loc.lat,
                longitude: loc.lng
            }))
 
        } catch (error) {
            // console.error(error.response?.data || error.message)
            return req.error(500, 'Error fetching state details')
        }
 
    })
    // this.on('get_addressdetails',async(req)=>{
    //     const {address,doreno,pincode,district,city}=req.data;
    //     if(!address){
    //         return req.error(404,'address is not found');
    //     }
    //     const url =`https://nominatim.openstreetmap.org/search?q=${address}&${doreno}&${pincode}&${district}&${city}&format=jsonaddressdetails=1&limit=1`;
    //     const response = await axios.get(url,{
    //         headers : {
    //             "User-Agent" : 'SAP CAP'
    //         }
    //     })
    //     const result = response.data;
    //     return data.map(loc=>({
    //         name: loc.name,
    //         latitude :loc.lat,
    //         longitude :loc.lon

    //     }))
    //     return result;

    //     // console.log(response);
    //     console.log(response.data);
        
        
    // })
 
    

   
});