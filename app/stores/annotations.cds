using MyService as service from '../../srv/services';
annotate service.Stores with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'Storesname',
                Value : Storesname,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Storeaddress',
                Value : Storeaddress,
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
            Label : 'Product',
            ID : 'Product',
            Target : 'StoretoProduct/@UI.LineItem#Product1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Employee',
            ID : 'Employee',
            Target : 'StoretoEmployee/@UI.LineItem#Employee1',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Storesname',
            Value : Storesname,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Storeaddress',
            Value : Storeaddress,
        },
    ],
);

annotate service.Product with @(
    UI.LineItem #Product1 : [
        {
            $Type : 'UI.DataField',
            Value : Productid,
            Label : 'Productid',
        },
        {
            $Type : 'UI.DataField',
            Value : Productname,
            Label : 'Productname',
        },
    ]
);

annotate service.Employee with @(
    UI.LineItem #Employee : [
        {
            $Type : 'UI.DataField',
            Value : EmployeetoStore.Employeeid,
            Label : 'Employeeid',
        },
        {
            $Type : 'UI.DataField',
            Value : EmployeetoStore.Productid,
            Label : 'Productid',
        },
        {
            $Type : 'UI.DataField',
            Value : EmployeetoStore.Storeaddress,
            Label : 'Storeaddress',
        },
        {
            $Type : 'UI.DataField',
            Value : EmployeetoStore.Storesname,
            Label : 'Storesname',
        },
    ],
    UI.LineItem #Employee1 : [
        {
            $Type : 'UI.DataField',
            Value : Employeeid,
            Label : 'Employeeid',
        },
        {
            $Type : 'UI.DataField',
            Value : EmployeeName,
            Label : 'EmployeeName',
        },
        {
            $Type : 'UI.DataField',
            Value : EmployeeNo,
            Label : 'EmployeeNo',
        },
        {
            $Type : 'UI.DataField',
            Value : StoreId,
            Label : 'StoreId',
        },
    ],
);

