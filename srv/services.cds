using db from '../db/schema';

service MyService {

    @odata.draft.enabled
    entity Customer as projection on db.Customer;
    entity Product as projection on db.Product;
    entity Orders as projection on db.Orders;
    entity Payments as projection on db.Payments; 
    entity Stores as projection on db.Stores;   
    entity Employee as projection on db.Employee;
    entity Delivery as projection on db.Delivery;

    // Custom action to calculate total purchase amount for a customer
    function Total(Customerid: Integer) returns Decimal;
}
