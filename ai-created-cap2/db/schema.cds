namespace contractManagementSrv;

entity Customers {
  key ID: UUID;
  customerID: String(50) @assert.unique @mandatory;
  customerName: String(100);
  contactEmail: String(100);
  phoneNumber: String(20);
  registrationDate: Date;
}
