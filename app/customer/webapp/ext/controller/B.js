sap.ui.define([
    "sap/m/MessageBox"
], function (MessageBox) {
    'use strict';

    // return {
        /**
         * Generated event handler.
         *
         * @param oContext the context of the page on which the event was fired. undefined for list report page.
         * @param aSelectedContexts the selected contexts of the table rows.
         */
        // changeText2: function () {
        //     debugger

        //     const newText = prompt("Enter new name:");

        //     if (newText !== null && newText !== "") {
        //         sap.ui.core.Element.getElementById("customer::CustomerObjectPage--fe::CustomAction::B").setText(newText);
        //     } else {
        //         MessageBox.warning("The box is empty");
        //     }

        // },
         return {
        total: async function (oContext, aSelectedContexts) {
            // MessageToast.show("Custom handler invoked.");
            debugger;
            var url = window.location.href;
            console.log(url);
            const id = url.match(/Customerid='([^,]+)'/)[1];
 
            console.log(id);
            let oModel = sap.ui.core.Element.getElementById("project1::CustomerObjectPage--fe::ObjectPageDynamicHeaderTitle-_actionsToolbar").getModel();
            let oFunc = oModel.bindContext(`/Total(...)`);
            oFunc.setParameter("Customerid", id)
            await oFunc.execute();
            const res = oFunc.getBoundContext().getObject();
            const totalAmount = res.totalAmount;
            console.log(totalAmount);
        
    
        }
        }
    });