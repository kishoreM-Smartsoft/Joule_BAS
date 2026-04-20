sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"contractmanagerapp/test/integration/pages/ContractsList",
	"contractmanagerapp/test/integration/pages/ContractsObjectPage"
], function (JourneyRunner, ContractsList, ContractsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('contractmanagerapp') + '/test/flpSandbox.html#contractmanagerapp-tile',
        pages: {
			onTheContractsList: ContractsList,
			onTheContractsObjectPage: ContractsObjectPage
        },
        async: true
    });

    return runner;
});

