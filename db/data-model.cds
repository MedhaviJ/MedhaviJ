namespace capbasic.db;

type charType : String(50); //instead of mentioning the length everytime we can use the type method

using {
  cuid,
  managed
} from '@sap/cds/common';

entity Customers : cuid, managed {
  //  key customerid : UUID;
  name    : charType default ''; //if we don't provide any value it will store as null. to avoid error we can set default value as empty.
  address : Composition of many Address on address.customer=$self;
  emailId : charType;
  // city    : String;
  // country : String;
  gender  : String @title: '{i18n>Gender}';
// createdBy: String;
// createdAt: DateTime;
// modifiedBy: String;
// modifiedAt: DateTime;

}

//for association scenario: one customer has many address, one address linked to only one customer
//for composition scenario: if we use association then we can create/delete records irrespective of the other tables.
// but in composition if we want to create a customer then the address should be present for that customer. when you delete the record of customer, the associated address will also be deleted. so capm will ensure that there is no child without parent.
// Association: 1. supports crudq 2.  if parent is deleted then child will not be deleted
//Composition: 1.supports crudq 2. if parent is deleted then child will be deleted. this is convinient in terms of data maintenance.
entity Address : cuid {
  details     : String;
  country     : String;
  city        : String;
  addressType : String;
  pincode     : String;
  street      : String;
  customer    : Association to Customers;
}

entity purchaseOrders: cuid{
  ponum: Integer;
  desc: String;
  poitem: Association to externalPurchaseItem on poitem.POItem = poitem_POItem;
  poitem_POItem: Integer;
}

entity externalPurchaseItem{
  key POItem:Integer;
  key POHNum: Integer;
  descr:String;
}