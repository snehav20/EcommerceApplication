sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"stores/test/integration/pages/StoresList",
	"stores/test/integration/pages/StoresObjectPage",
	"stores/test/integration/pages/ProductObjectPage"
], function (JourneyRunner, StoresList, StoresObjectPage, ProductObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('stores') + '/test/flp.html#app-preview',
        pages: {
			onTheStoresList: StoresList,
			onTheStoresObjectPage: StoresObjectPage,
			onTheProductObjectPage: ProductObjectPage
        },
        async: true
    });

    return runner;
});

