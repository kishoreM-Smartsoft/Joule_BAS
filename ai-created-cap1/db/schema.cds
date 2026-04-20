namespace contractManagementSrv;

entity Customers {
  key ID: UUID;
  customerID: String(10) @assert.unique @mandatory;
  firstName: String(50);
  lastName: String(50);
  email: String(100);
  phoneNumber: String(15);
}
