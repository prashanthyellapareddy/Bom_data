@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
@Metadata.allowExtensions: true
@OData.hierarchy.recursiveHierarchy:[{ entity.name: 'ZPY_BOM_DATA_HR' }]
define view entity ZPY_C_BOM_DATA
with parameters
    @EndUserText.label: 'Old BOM Version'
    @Consumption.valueHelpDefinition: [{  entity: { name: 'ZPY_C_BOM_VERSION_VH', element: 'version' } }]
    p_old_version : ypversion,
    @EndUserText.label: 'New BOM Version'
    @Consumption.valueHelpDefinition: [{  entity: { name: 'ZPY_C_BOM_VERSION_VH', element: 'version' } }]
    p_new_version : ypversion
  as select from ZPY_I_BOM_DATA(
                  p_old_version : $parameters.p_old_version,
                  p_new_version : $parameters.p_new_version
               )
  association of many to one ZPY_C_BOM_DATA as _bom_data on  $projection.ParentMaterial = _bom_data.Material
                                                          and $projection.BomNumber      = _bom_data.BomNumber

{
 @Consumption.valueHelpDefinition: [{  entity.name: 'ZPY_I_BOM_STLNR_VH',   entity.element: 'stlnr'   }]  
  key ZPY_I_BOM_DATA.BomNumber,
  key ZPY_I_BOM_DATA.Material,
      ZPY_I_BOM_DATA.ParentMaterial,
      ZPY_I_BOM_DATA.NewVersion,
      ZPY_I_BOM_DATA.OldVersion,
      @Semantics.quantity.unitOfMeasure: 'Meins'
      ZPY_I_BOM_DATA.oldmenge,
      @Semantics.quantity.unitOfMeasure: 'Meins'
      ZPY_I_BOM_DATA.newmenge,
      ZPY_I_BOM_DATA.QuantityChange,
      ZPY_I_BOM_DATA.QtyIcon,
      ZPY_I_BOM_DATA.meins,
      ZPY_I_BOM_DATA.posnr,
      @Search.defaultSearchElement: true
      ZPY_I_BOM_DATA.Plant,
      ZPY_I_BOM_DATA.DeltaStatus,
      ZPY_I_BOM_DATA.IconColor,
      ZPY_I_BOM_DATA.CreatedBy,
      ZPY_I_BOM_DATA.CreatedAt,
      ZPY_I_BOM_DATA.LastChangedBy,
      ZPY_I_BOM_DATA.LastChangedAt,
      /* Associations */
      // ZPY_I_BOM_DATA1._bom_data
      /* Associations */
      _bom_data
}
