using { dummy.project1 as db } from '../db/schema';

@path: '/catalog'
service CatalogService {

    @odata.draft.enabled
    entity Customers as projection on db.Customers;

    entity Products  as projection on db.Products;
    entity Orders    as projection on db.Orders;
    entity CustomerSnapshots as projection on db.CustomerSnapshots;
    entity ProductSnapshots  as projection on db.ProductSnapshots;
    entity OrderSnapshots    as projection on db.OrderSnapshots;

    action restoreVersion(customerID: UUID, versionNo: Integer)
        returns Customers;
    action deleteVersion(customerID: UUID, versionNo: Integer)
        returns Boolean;
}