sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"vehiclemanagement/test/integration/pages/VehiclesList",
	"vehiclemanagement/test/integration/pages/VehiclesObjectPage"
], function (JourneyRunner, VehiclesList, VehiclesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('vehiclemanagement') + '/test/flp.html#app-preview',
        pages: {
			onTheVehiclesList: VehiclesList,
			onTheVehiclesObjectPage: VehiclesObjectPage
        },
        async: true
    });

    return runner;
});

