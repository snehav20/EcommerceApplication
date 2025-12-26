sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"customer/test/integration/pages/CustomerList",
	"customer/test/integration/pages/CustomerObjectPage",
	"customer/test/integration/pages/OrdersObjectPage"
], function (JourneyRunner, CustomerList, CustomerObjectPage, OrdersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('customer') + '/test/flp.html#app-preview',
        pages: {
			onTheCustomerList: CustomerList,
			onTheCustomerObjectPage: CustomerObjectPage,
			onTheOrdersObjectPage: OrdersObjectPage
        },
        async: true
    });

    return runner;
});

