@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'copy for Version selection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZPY_I_BOM_DATA
with parameters

    p_old_version : abap.char( 2 ),
    p_new_version : abap.char( 2 )

  as select from ZPY_I_BOM_DATA_SEL (
                  p_old_version : $parameters.p_old_version,
                  p_new_version : $parameters.p_new_version
               )
  
  association of many to one ZPY_I_BOM_DATA as _bom_data on  $projection.ParentMaterial = _bom_data.Material
                                                          and $projection.BomNumber      = _bom_data.BomNumber
                                                          
{
  
  key ZPY_I_BOM_DATA_SEL.BomNumber,
  key ZPY_I_BOM_DATA_SEL.Material,
      ZPY_I_BOM_DATA_SEL.ParentMaterial,
      ZPY_I_BOM_DATA_SEL.NewVersion,
      ZPY_I_BOM_DATA_SEL.OldVersion,
      @Semantics.quantity.unitOfMeasure: 'Meins'
      ZPY_I_BOM_DATA_SEL.oldmenge,
      @Semantics.quantity.unitOfMeasure: 'Meins'
      ZPY_I_BOM_DATA_SEL.newmenge,
      ZPY_I_BOM_DATA_SEL.meins,
      ZPY_I_BOM_DATA_SEL.QuantityChange,

      ZPY_I_BOM_DATA_SEL.posnr,
      ZPY_I_BOM_DATA_SEL.Plant,
      ZPY_I_BOM_DATA_SEL.DeltaStatus,
      case DeltaStatus
      when 'ADDED' then 3
      when 'UNCHANGED' then 2
      when 'DELETED' then 1
      else 0
      end  as IconColor,
      case QuantityChange
      when 'No Change in Qty'
      then 2
       when 'Qty Increased'
       then 3
       when 'Qty Decreased'
       then 1
       when 'Qty/Part Added'
       then 3
       when 'Qty/Part Deleted'
       then 1
       else 0
       end as QtyIcon,
      ZPY_I_BOM_DATA_SEL.CreatedBy,
      ZPY_I_BOM_DATA_SEL.CreatedAt,
      ZPY_I_BOM_DATA_SEL.LastChangedBy,
      ZPY_I_BOM_DATA_SEL.LastChangedAt,
      _bom_data
} 
