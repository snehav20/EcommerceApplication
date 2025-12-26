sap.ui.define([
    "sap/ui/model/Filter",
    "sap/ui/model/FilterOperator"
], function (Filter, FilterOperator) {
    "use strict";

    return {

        onTotalSum: async function (oContext) {
            debugger

            // Get model from binding context
            const oModel = oContext.getModel();
            const Customerid = oContext.getProperty("Customerid");

            // Bind Orders list with filter
            const oListBinding = oModel.bindList("/Orders", null, null, [
                new Filter("Customerid", FilterOperator.EQ, Customerid)
            ]);

            try {
                const aContexts = await oListBinding.requestContexts();

                if (!aContexts || aContexts.length === 0) {
                    alert("No orders found for this customer.");
                    return;
                }

                let total = 0;

                aContexts.forEach(ctx => {
                    total += Number(ctx.getProperty("TotalAmount") || 0);
                });

                alert("Total Orders Price: " + total);

            } catch (error) {
                console.error(error);
                alert("Error while reading orders.");
            }
        }

    };
});