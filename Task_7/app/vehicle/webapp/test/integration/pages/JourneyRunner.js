sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"vehicle/test/integration/pages/DealersList",
	"vehicle/test/integration/pages/DealersObjectPage"
], function (JourneyRunner, DealersList, DealersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('vehicle') + '/test/flp.html#app-preview',
        pages: {
			onTheDealersList: DealersList,
			onTheDealersObjectPage: DealersObjectPage
        },
        async: true
    });

    return runner;
});

