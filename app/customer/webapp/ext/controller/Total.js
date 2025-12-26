sap.ui.define([
    "sap/m/MessageBox"
], function(MessageBox) {
    'use strict';

    return {
        /**
         * Generated event handler.
         *
         * @param oContext the context of the page on which the event was fired. `undefined` for list report page.
         * @param aSelectedContexts the selected contexts of the table rows.
         */
        Calculate: function(oContext, aSelectedContexts) {
            debugger
             
             var Order = sap.ui.core.Element.getElementById("customer::CustomerObjectPage--fe::table::CustomertoOrders::LineItem::Orders-innerTable").getItems();    
             let sum=0;
            for(let o of Order){
                let value = o.getBindingContext().getObject();
                sum+=Number(value.TotalAmount);
                // sum+=Number(value.TotalAmount);
             }
             MessageBox.alert('TotalAmount is' +sum)
        }
    }
});
