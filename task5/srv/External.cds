namespace ExternalAPI.srv;

using {API_SERVICE_ORDER_SRV as s4 }from'./external/API_SERVICE_ORDER_SRV';
// using{ API_SERVICE_ORDER_SRV as db}from'../db/schema';

service Externalservice{
    entity A_ServiceOrderConfirmation as projection on s4.A_ServiceOrderConfirmation;
    // entity A_ServiceOrder as projection on s4.A_ServiceOrder;


}


