const cds = require('@sap/cds');
 
module.exports = cds.service.impl(async function () {
 
    const { Vehicles, Orders, Dealers, States } = this.entities;
 
 
    this.before('CREATE', '*', async (req) => {
 
        const entityName = req.target.name;
 
        console.log(`Creating record in entity: ${entityName}`);
 
        const data = req.data;
 
        for (const field in data) {
 
            if (data[field] === null || data[field] === undefined || data[field]==="") {
                return req.error(400, `Field ${field} cannot be empty`);
            }
 
        }
 
    });
 
    this.on('CREATE', '*', async (req) => {
        const entity = req.target.name;
        const data = req.data;
        const tc = cds.tx(req); //transaction
        await tc.run(INSERT.into(entity).entries(data));
    });
 
    function getUpdatedVehicleId(vehicle){
 
       
    }
 
 
    // async function getTax(vehicleData){
 
    //     let tax = 0;
    //     let plateNumber = "";
    //     let vehicleId = vehicleData.vehicle_vehicleID;
    //     let dealerLocation = await SELECT('location').from(Dealers).where({ vehicleId });
 
    //     return {tax, plateNumber};
    // }
   
    this.on('UPDATE', Vehicles,async (req) => {
       
        const { vehicleID, cur_price } = req.data;
 
        const currentPrice = await SELECT.one.from(Vehicles).where({ vehicleID }).columns('cur_price');
 
        await UPDATE(Vehicles)
            .set({ cur_price    : cur_price,
                    old_price   : currentPrice
             })
            .where({ vehicleID });
 
        return `Vehicle ${vehicleID} price ${cur_price} updated successfully`;
    })
    this.before('CREATE','Vehicles',async(req)=>{
        const{vehicleId} = req.data;
        const VID = await SELECT.one.from(Vehicles).columns('vehicleID')
        
        let newVID;
        const newVId = VehiclesID;
        


        
       
    })
 
});