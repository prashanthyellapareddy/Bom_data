@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOM Version Value Help'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #BASIC
define view entity ZPY_I_BOM_VERSION_VH as select distinct from zpy_bom_data
{
    
@EndUserText.label: 'BOM Version'
  key version
    
}
