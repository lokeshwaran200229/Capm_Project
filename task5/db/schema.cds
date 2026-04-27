namespace Service.db;

  using {API_SERVICE_ORDER_SRV as s4} from '../srv/external/API_SERVICE_ORDER_SRV';

// entity A_ServiceOrder{
//     Servicedata : String
// }
entity A_ServiceOrderConfirmation as projection on s4.A_ServiceOrderConfirmation{
    ServiceOrder,
    ServiceConfirmation
}
entity ServiceOrderAprovel{
  key orederId : String;
  Status : String default 'pending';

}

