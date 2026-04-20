sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"customermanagementapp/test/integration/pages/CustomersList",
	"customermanagementapp/test/integration/pages/CustomersObjectPage"
], function (JourneyRunner, CustomersList, CustomersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('customermanagementapp') + '/test/flpSandbox.html#customermanagementapp-tile',
        pages: {
			onTheCustomersList: CustomersList,
			onTheCustomersObjectPage: CustomersObjectPage
        },
        async: true
    });

    return runner;
});

