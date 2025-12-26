using MyService as service from '../../srv/services';
annotate service.Customer with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'Customerid',
                Value : Customerid,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Customername',
                Value : Customername,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Orders',
            ID : 'Orders',
            Target : 'CustomertoOrders/@UI.LineItem#Orders',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Customerid',
            Value : Customerid,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Customername',
            Value : Customername,
        },
        {
            $Type : 'UI.DataField',
            Value : OrdersTotal,
            Label : 'OrdersTotal',
        },
    ],
    UI.Identification : [
        
    ],
    );

annotate service.Orders with @(
    UI.LineItem #Customer : [
        {
            $Type : 'UI.DataField',
            Value : OrderstoCustomer.CustomertoOrders.Customerid,
            Label : 'Customerid',
        },
        {
            $Type : 'UI.DataField',
            Value : OrderstoCustomer.CustomertoOrders.Deliveryid,
            Label : 'Deliveryid',
        },
        {
            $Type : 'UI.DataField',
            Value : OrderstoCustomer.CustomertoOrders.Orderid,
            Label : 'Orderid',
        },
        {
            $Type : 'UI.DataField',
            Value : OrderstoCustomer.CustomertoOrders.Productid,
            Label : 'Productid',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Delivery',
            ID : 'Delivery',
            Target : 'OrderstoProduct/@UI.LineItem#Delivery1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Payment',
            ID : 'Payment',
            Target : 'OrderstoProduct/@UI.LineItem#Payment1',
        },
    ],
    UI.LineItem #Orders : [
        {
            $Type : 'UI.DataField',
            Value : Customerid,
            Label : 'Customerid',
        },
        {
            $Type : 'UI.DataField',
            Value : Orderid,
            Label : 'Orderid',
        },
        {
            $Type : 'UI.DataField',
            Value : Productid,
            Label : 'Productid',
        },
        {
            $Type : 'UI.DataField',
            Value : TotalAmount,
            Label : 'TotalAmount',
        },
    ],
);

annotate service.Product with @(
    UI.LineItem #Product : [
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoProduct.Productid,
            Label : 'Productid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoProduct.Productname,
            Label : 'Productname',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.Customerid,
            Label : 'Customerid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.Deliveryid,
            Label : 'Deliveryid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.Orderid,
            Label : 'Orderid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.Productid,
            Label : 'Productid',
        },
    ],
    UI.LineItem #Payment : [
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoPayments.Orderid,
            Label : 'Orderid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoPayments.Paymentid,
            Label : 'Paymentid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoPayments.Paymenttype,
            Label : 'Paymenttype',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoPayments.Productid,
            Label : 'Productid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.Customerid,
            Label : 'Customerid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.Deliveryid,
            Label : 'Deliveryid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.Orderid,
            Label : 'Orderid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.Productid,
            Label : 'Productid',
        },
    ],
    UI.LineItem #Delivery : [
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoProduct.Productid,
            Label : 'Productid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoProduct.Productname,
            Label : 'Productname',
        },
    ],
    UI.LineItem #Payment1 : [
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoPayments.Orderid,
            Label : 'Orderid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoPayments.Paymentid,
            Label : 'Paymentid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoPayments.Paymenttype,
            Label : 'Paymenttype',
        },
    ],
    UI.LineItem #Delivery1 : [
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoDelivery.Deliveryid,
            Label : 'Deliveryid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoDelivery.DPersonno,
            Label : 'DPersonno',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoDelivery.Employeeid,
            Label : 'Employeeid',
        },
        {
            $Type : 'UI.DataField',
            Value : ProducttoOrders.OrderstoDelivery.Orderid,
            Label : 'Orderid',
        },
    ],
);

