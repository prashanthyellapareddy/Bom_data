@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Selecting from 2 tables'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZPY_I_BOM_DATA_SEL
  with parameters
    p_old_version : abap.char( 2 ),
    p_new_version : abap.char( 2 )
  
  as select from    zpy_bom_data as new_ver
    left outer join zpy_bom_data as old_ver on  old_ver.stlnr   = new_ver.stlnr
                                            and old_ver.matnr   = new_ver.matnr
                                            and old_ver.version = $parameters.p_old_version
{
  key new_ver.stlnr         as BomNumber,
  key new_ver.matnr         as Material,
      new_ver.idnrk         as ParentMaterial,
      new_ver.version       as NewVersion,
      old_ver.version       as OldVersion,
      new_ver.werks         as Plant,
      new_ver.posnr         as posnr,
      @Semantics.quantity.unitOfMeasure: 'Meins'
      new_ver.menge         as newmenge,
      @Semantics.quantity.unitOfMeasure: 'Meins'
      old_ver.menge         as oldmenge,
      new_ver.meins         as meins,

      /* ── Delta indicator ──────────────────────────────────────
         ADDED   = row in new version, no matching row in old
         Compare old_ver.material: if null → it's a new addition
      ─────────────────────────────────────────────────────────── */
      case
        when old_ver.matnr is null  then 'ADDED'
         else 'UNCHANGED'
      end                   as DeltaStatus,

      case
      when old_ver.menge = new_ver.menge
         then 'No Change in Qty'                  -- Same Qty
       when old_ver.menge < new_ver.menge
          then 'Qty Increased'
       when old_ver.menge > new_ver.menge
          then 'Qty Decreased'
       when old_ver.menge is null and new_ver.menge is not null
       then 'Qty/Part Added'
       else ' '
      end                   as QuantityChange,

      new_ver.createdby     as CreatedBy,
      new_ver.createdat     as CreatedAt,
      new_ver.lastchangedby as LastChangedBy,
      new_ver.lastchangedat as LastChangedAt


}
where
  new_ver.version = $parameters.p_new_version

union all

/* ── DELETED rows: in old version but NOT in new ────────────── */
select from       zpy_bom_data as old_ver

  left outer join zpy_bom_data as new_ver on  new_ver.stlnr   = old_ver.stlnr
                                          and new_ver.matnr   = old_ver.matnr
                                          and new_ver.version = $parameters.p_new_version


{
  key old_ver.stlnr         as BomNumber,
  key old_ver.matnr         as Material,
      old_ver.idnrk         as ParentMaterial,
      new_ver.version       as NewVersion,
      old_ver.version       as OldVersion,
      old_ver.werks         as Plant,
      old_ver.posnr         as posnr,
      new_ver.menge         as newmenge,
      old_ver.menge         as oldmenge,
      old_ver.meins         as meins,
      case
      when new_ver.matnr is null then 'DELETED'
      else 'UNCHANGED'
      end                   as DeltaStatus,

      case
            when old_ver.menge = new_ver.menge
               then 'No Change in Qty'                  -- Same Qty
             when old_ver.menge < new_ver.menge
                then 'Qty Increased'
             when old_ver.menge > new_ver.menge
                then 'Qty Decreased'
              when new_ver.menge is null and old_ver.menge is not null
             then 'Qty/Part Deleted'
              else ' '

           end              as QuantityChange,

      old_ver.createdby     as CreatedBy,
      old_ver.createdat     as CreatedAt,
      old_ver.lastchangedby as LastChangedBy,
      old_ver.lastchangedat as LastChangedAt
}
where

      old_ver.version = $parameters.p_old_version
  and new_ver.matnr   is null
