//const cds = require('@sap/cds');
//module.exports = cds.service.impl(function(srv){
//    srv.on('greet',async(req)=>{
     
//        const {name} = req.data
  //      console.log(req.data)
//        return name
  //  })
//})

// const cds = require('@sap/cds');
//module.exports = cds.service.impl(function(srv){
  //  srv.on('wish',async(req)=>{
       
//        const {name} = req.data
//        console.log(req.data)
//        return name
   // })
//})const cds = require('@sap/cds');
const cds = require('@sap/cds');

module.exports = cds.service.impl(function () {

    // const { Orders } = this.entities;

    // // Handle custom action "Total"
    // this.on('Total', async (req) => {
    //     const { Customerid } = req.data;
    //     if (!Customerid) {
    //         return req.error(400, "Customerid is required");
    //     }

    //     try {
    //         // Sum TotalAmount for all orders of this customer
    //         const result = await SELECT.one.from(Orders)
    //             .columns`sum(TotalAmount) as total`
    //             .where`Customerid = ${Customerid}`;

    //         return result.total ?? 0;

    //     } catch (err) {
    //         return req.error(500, "Failed to calculate total: " + err.message);
    //     }
    // });
    this.on ('Total', async function (req) {
        debugger
        console.log("req", req)
        var custid = req.data.Customerid;
        console.log("Customerid", custid);
        let orders = await SELECT ('Orders') .where ({Customerid : custid});
        console.log('orders', orders)
        

       var sum=0;
            for(let o of orders){
                var value = o.TotalAmount;
                sum+=Number(value);

              }

              return {TotalAmount : sum}
            });
});
