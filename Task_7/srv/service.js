const cds = require('@sap/cds');
const { path } = require('@sap/cds/lib/compile/parse');
const { SELECT, UPDATE, INSERT,where, DELETE } = require('@sap/cds/lib/ql/cds-ql');
 
module.exports = cds.service.impl(async function () {
    
    const { Vehicles, Orders, Dealers, States } = this.entities;
    const destination = cds.connect.to('cordenates');
      
    this.on('get_statedetails',async(req)=>{
        const result = (await destination).send({
            method : 'GET',
            path   : `/odata/v4/geo/get_statedetails(state='${req.data.state}')`
        })
        return result
    })

    this.before('CREATE', '*', async (req) => {
        const entityName = req.target.name;
 
        console.log(`Creating record in entity: ${entityName}`);
 
        const data = req.data;
 
        for (const field in data) {
 
            if (data[field] === null || data[field] === undefined) {
                req.error(400, `Field ${field} cannot be empty`);
            }
        }
 
    });
    this.on('CREATE', Vehicles, async (req) => {

    const tx = cds.tx(req);
    const data = req.data;

    const updatedData = await getUpdatedVehicleID(req, data);
     console.log('updatedData');
    
    await tx.run(INSERT.into(Vehicles).entries(updatedData));

    return updatedData;
});
async function getUpdatedVehicleID(req, vehicle) {
    console.log('getUpdatedVehicleID');
    
    const dealerId = vehicle.dealer_dealerId;

    if (!dealerId) {
        req.error(400, 'Dealer ID missing');
    }
    // console.log('dealerId');
    // console.log(dealerId);

    const dealer = await SELECT.one.from(Dealers).where({ dealerId });
//    console.log(dealer.stateId);
    
    if (!dealer) {
        req.error(404, `Dealer ${dealerId} not found`);
    }
    
    const stateId = dealer.state_stateId;
    const state = await SELECT.one.from(States).where({stateId})
    console.log('state');
    
    if (!state) {
        req.error(404, 'State not found');
    }

     const randomId = Math.floor(Math.random() * 9000) + 1000;
    // console.log('Final');

    vehicle.vehicleId = state.stateCode + randomId;
    return vehicle;
}
   
    this.on('UPDATE', Vehicles,async (req) => {
       
        const { vehicleId, cur_price } = req.data;
 
        const newPrice = cur_price;
        const vehicleData = await SELECT.one.from(Vehicles).where({ vehicleId });
       
        const currentPrice = vehicleData.cur_price;//for filter the records
       
        await UPDATE(Vehicles)
            .set({ cur_price    : newPrice,
                    old_price   : currentPrice
             })
            .where({ vehicleId });
 
        return `Vehicle ${vehicleId} price ${cur_price} updated successfully`;
    })

    this.on('CREATE',Dealers,async(req)=>{
        const data = req.data;
        const stateId = data.stateId;

        const state = await SELECT.one.from(States).where({stateId : stateId});

        const result = (await destination).send({
            method : 'GET',
            path   : `/odata/v4/geo/get_statedetails(state='${state}')`
        })
        return result
        
    })

   });
 
