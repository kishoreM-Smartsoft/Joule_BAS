using { contractManagementSrvSrv } from '../../srv/service.cds';

annotate contractManagementSrvSrv.Customers with @UI.DataPoint #firstName: {
  Value: firstName,
  Title: 'First Name',
};
annotate contractManagementSrvSrv.Customers with @UI.DataPoint #lastName: {
  Value: lastName,
  Title: 'Last Name',
};
annotate contractManagementSrvSrv.Customers with @UI.DataPoint #email: {
  Value: email,
  Title: 'Email',
};
annotate contractManagementSrvSrv.Customers with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#firstName', ID: 'FirstName' },
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#lastName', ID: 'LastName' },
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#email', ID: 'Email' }
];
annotate contractManagementSrvSrv.Customers with @UI.HeaderInfo: {
  TypeName: 'Customer',
  TypeNamePlural: 'Customers',
  Title: { Value: customerID }
};
annotate contractManagementSrvSrv.Customers with {
  ID @UI.Hidden
};
annotate contractManagementSrvSrv.Customers with @UI.Identification: [{ Value: customerID }];
annotate contractManagementSrvSrv.Customers with {
  customerID @Common.Label: 'Customer ID';
  firstName @Common.Label: 'First Name';
  lastName @Common.Label: 'Last Name';
  email @Common.Label: 'Email';
  phoneNumber @Common.Label: 'Phone Number'
};
annotate contractManagementSrvSrv.Customers with {
  ID @Common.Text: { $value: customerID, ![@UI.TextArrangement]: #TextOnly };
};
annotate contractManagementSrvSrv.Customers with @UI.SelectionFields: [
  customerID
];
annotate contractManagementSrvSrv.Customers with @UI.LineItem : [
    { $Type: 'UI.DataField', Value: customerID },
    { $Type: 'UI.DataField', Value: firstName },
    { $Type: 'UI.DataField', Value: lastName },
    { $Type: 'UI.DataField', Value: email },
    { $Type: 'UI.DataField', Value: phoneNumber }
];
annotate contractManagementSrvSrv.Customers with @UI.FieldGroup #CustomerDetailsSection: {
  $Type: 'UI.FieldGroupType', Data: [
    { $Type: 'UI.DataField', Value: customerID },
    { $Type: 'UI.DataField', Value: firstName },
    { $Type: 'UI.DataField', Value: lastName },
    { $Type: 'UI.DataField', Value: email },
    { $Type: 'UI.DataField', Value: phoneNumber }

  ]
};


annotate contractManagementSrvSrv.Customers with @UI.Facets: [
  {
    $Type: 'UI.CollectionFacet',
    ID: 'DetailsTab',
    Label: 'Details',
    Facets: [
      { $Type: 'UI.ReferenceFacet', ID: 'CustomerDetailsSection', Label: 'Customer Details', Target: '@UI.FieldGroup#CustomerDetailsSection' } ]
  }
];