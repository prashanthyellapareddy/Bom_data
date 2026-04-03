@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOM Version Value Help (Consumption)'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #CONSUMPTION
@UI.presentationVariant: [{ sortOrder: [{ by : 'version', direction: #ASC  }] }]

define view entity ZPY_C_BOM_VERSION_VH as select from ZPY_I_BOM_VERSION_VH
{
    key version
}
