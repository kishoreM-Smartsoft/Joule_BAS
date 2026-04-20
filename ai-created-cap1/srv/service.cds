using { contractManagementSrv } from '../db/schema.cds';

service contractManagementSrvSrv {
  @odata.draft.enabled
  entity Customers as projection on contractManagementSrv.Customers;
}