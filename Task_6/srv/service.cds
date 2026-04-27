
service GeoService {
 
    function get_location(pincode:String) returns many{
        name :String;
        latitude: String;
        longitude:String;
        District:String;
    }
    function get_statedetails(state:String)returns many{
        city : String;
        state : String;
        District : String;
        pincode:String;

    }
    // function get_addressdetails(address:String)returns{
    //     name :String;
    //     state : String;
    //     District : String;
    //     pincode:String;
    // }

 
}