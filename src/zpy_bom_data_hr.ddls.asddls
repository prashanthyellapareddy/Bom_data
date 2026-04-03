@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Hierarchy: Read Only: BOM Data Hierarchy'
@Metadata.allowExtensions: true
define hierarchy ZPY_BOM_DATA_HR

with parameters
    p_old_version : ypversion,
    p_new_version : ypversion

  as parent child hierarchy (
    source ZPY_I_BOM_DATA
(
             p_old_version: $parameters.p_old_version,
             p_new_version: $parameters.p_new_version
           )
    
    child to parent association _bom_data
    start where ParentMaterial is initial
    siblings order by posnr ascending
  )
{   
    
    key Material,
    key BomNumber,
     NewVersion,
     OldVersion,
    DeltaStatus,
    oldmenge,
    newmenge,
    QuantityChange,
    meins
         
}
