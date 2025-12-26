namespace db;

entity Customer {
    key Customerid : Integer;
    Customername  : String;
    OrdersTotal   : Decimal(10,2);
    CustomertoOrders : Composition of many Orders on CustomertoOrders.OrderstoCustomer = $self;
}

entity Orders {
    key Orderid      : Integer;
    key Customerid   : Integer @readonly;
    key Productid    : Integer;
    TotalAmount      : Decimal(10,2);
    OrderstoCustomer : Association to one Customer on OrderstoCustomer.Customerid = Customerid;
    OrderstoProduct  : Association to many Product on OrderstoProduct.Productid = Productid;
    OrderstoPayments : Composition of one Payments on OrderstoPayments.PaymentstoOrders = $self;
    OrderstoDelivery : Composition of one Delivery on OrderstoDelivery.DeliverytoOrders = $self;
}

entity Product {
    key Productid : Integer;
    key StoreId   : Integer;
    Productname   : String;
    Producttostore: Association to one Stores on Producttostore.StoreId = StoreId;
    ProducttoOrders: Composition of one Orders on ProducttoOrders.OrderstoProduct = $self;
}

entity Payments {
    key Paymentid : Integer;
    key Orderid   : Integer;
    Paymenttype   : String;
    PaymentstoOrders: Association to one Orders on PaymentstoOrders.Orderid = Orderid;
}

entity Delivery {
    key Deliveryid : Integer;
    key Orderid    : Integer;
    key Employeeid : Integer;
    DPersonno      : String;
    DeliverytoOrders: Association to one Orders on DeliverytoOrders.Orderid = Orderid;
    DeliverytoEmployee: Association to one Employee on DeliverytoEmployee.Employeeid = Employeeid;
}

entity Stores {
    key StoreId : Integer;
    Storesname   : String;
    Storeaddress : String;
    StoretoProduct : Composition of many Product on StoretoProduct.Producttostore = $self;
    StoretoEmployee: Composition of many Employee on StoretoEmployee.EmployeetoStore = $self;
}

entity Employee {
    key Employeeid : Integer;
    key StoreId    : Integer;
    EmployeeName   : String;
    EmployeeNo     : Integer;
    EmployeetoStore  : Association to one Stores on EmployeetoStore.StoreId = StoreId;
    EmployeetoDelivery: Composition of many Delivery on EmployeetoDelivery.DeliverytoEmployee = $self;
}
