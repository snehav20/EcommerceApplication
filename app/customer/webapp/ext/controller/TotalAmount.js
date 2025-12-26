sap.ui.define([
    "sap/m/MessageToast"
], function(MessageToast) {
    'use strict';

    return {
        /**
         * Generated event handler.
         *
         * @param oContext the context of the page on which the event was fired. `undefined` for list report page.
         * @param aSelectedContexts the selected contexts of the table rows.
         */
        Calculate: function() {
            debugger

            var Orders = sap.ui.core.Element.getElementById("customer::CustomerObjectPage--fe::table::CustomertoOrders::LineItem::Orders-innerTable").getItems();    
            let sum=0
            for(Orders of Orders){
                let value = Orders.getBindingContext().getObject();
                sum+=value.Total
             }
             alert("total",sum)
   
        }
    };
});
