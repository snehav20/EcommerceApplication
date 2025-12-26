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
        showPop : function(){
            
            var ButtonA = sap.ui.core.Element.getElementById("customer::CustomerObjectPage--fe::CustomAction::Button")._buttonPressed;
            var ButtonB = sap.ui.core.Element.getElementById("customer::CustomerObjectPage--fe::CustomAction::ButtonB")._buttonPressed;
            var ButtonC = sap.ui.core.Element.getElementById("customer::CustomerObjectPage--fe::CustomAction::ButtonC")._buttonPressed;
            
            if(ButtonA===0 && ButtonB===false && ButtonC===false){   
                MessageBox.show("ButtonA was clicked");
            }
            else if (ButtonB===0 && ButtonC===false && ButtonA===false){
                MessageBox.show("ButtonB was clicked");
            }
            else if(ButtonC===0 && ButtonA===false && ButtonB===false){ 
             MessageBox.show("ButtonC was clicked")
        }

    }
        
        // showPop: async function (oContext, aSelectedContexts) {
        //     // MessageToast.show("Custom handler invoked.");
        //     debugger;
        //     var url = window.location.href;
        //     console.log(url);
        //      const id = url.match(/Customerid=([^,]+)/)[1];
        // //   const id = sap.ui.core.Element.getElementById("customer::CustomerObjectPage--fe::FormContainer::GeneratedFacet1::FormElement::DataField::Customerid::Field-display").getText()
        //     console.log(id);
        //     let oModel = sap.ui.core.Element.getElementById("customer::CustomerObjectPage--fe::ObjectPageDynamicHeaderTitle-_actionsToolbar").getModel();
        //     let oFunc = oModel.bindContext(`/Total(...)`);
        //     oFunc.setParameter("Customerid", id)
        //     await oFunc.execute();
        // }

}
});
 
        