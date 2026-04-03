@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOM Number Value Help'
@Metadata.ignorePropagatedAnnotations: true

@VDM.viewType: #CONSUMPTION

@UI.presentationVariant: [{
  sortOrder: [
    { by: 'stlnr', direction: #ASC }
  ]
}]

define view entity ZPY_C_BOM_STLNR_VH
  as select from ZPY_I_BOM_STLNR_VH
{
  key stlnr
}
