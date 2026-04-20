using { contractManagementSrvSrv } from '../../srv/service.cds';

annotate contractManagementSrvSrv.Customers with @UI.DataPoint #customerName: {
  Value: customerName,
  Title: 'Customer Name',
};
annotate contractManagementSrvSrv.Customers with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#customerName', ID: 'CustomerName' }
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
  customerName @Common.Label: 'Customer Name';
  contactEmail @Common.Label: 'Contact Email';
  phoneNumber @Common.Label: 'Phone Number';
  registrationDate @Common.Label: 'Registration Date'
};
annotate contractManagementSrvSrv.Customers with {
  ID @Common.Text: { $value: customerID, ![@UI.TextArrangement]: #TextOnly };
};
annotate contractManagementSrvSrv.Customers with @UI.SelectionFields: [
  customerID
];
annotate contractManagementSrvSrv.Customers with @UI.LineItem : [
    { $Type: 'UI.DataField', Value: customerID },
    { $Type: 'UI.DataField', Value: customerName },
    { $Type: 'UI.DataField', Value: contactEmail },
    { $Type: 'UI.DataField', Value: phoneNumber },
    { $Type: 'UI.DataField', Value: registrationDate }
];
annotate contractManagementSrvSrv.Customers with @UI.FieldGroup #CustomerDetailsSection: {
  $Type: 'UI.FieldGroupType', Data: [
    { $Type: 'UI.DataField', Value: customerID },
    { $Type: 'UI.DataField', Value: customerName },
    { $Type: 'UI.DataField', Value: contactEmail },
    { $Type: 'UI.DataField', Value: phoneNumber },
    { $Type: 'UI.DataField', Value: registrationDate }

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