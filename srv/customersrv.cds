using {capbasic.db as dataModels} from '../db/data-model';
service CustomerService {

    Entity Customers as projection on dataModels.Customers;
    Entity purchaseOrders as projection on dataModels.purchaseOrders;
    Entity externalPurchaseItem as projection on dataModels.externalPurchaseItem;
    entity Address as projection on dataModels.Address;
}