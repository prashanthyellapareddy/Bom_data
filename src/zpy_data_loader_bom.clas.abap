CLASS zpy_data_loader_bom DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    METHODS fill_transaction_data.
    METHODS fill_transaction_data1.
    METHODS fill_transaction_data2.
    METHODS fill_transaction_data3.
    METHODS fill_master_data.
    METHODS fill_master_data1.
    METHODS fill_master_data2.
    METHODS fill_master_data3.
    METHODS flush.

ENDCLASS.



CLASS zpy_data_loader_bom IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    flush( ).
    fill_master_data( ).
    fill_master_data1( ).
    fill_master_data2(  ).
    fill_master_data3(  ).

    fill_transaction_data(  ).
    fill_transaction_data1(  ).
    fill_transaction_data2(  ).
    fill_transaction_data3(  ).
    out->write(
      EXPORTING
        data   = 'processing is completed successfully!'
    ).
  ENDMETHOD.


  METHOD fill_master_data.
    DATA : lt_bom_data TYPE TABLE OF zpy_bom_data.

    APPEND VALUE #( stlnr = '00000025' matnr = '0010-00070B'  version = 'V1' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0010-00346B'  version = 'V1' createdby = 'E180954' ) TO lt_bom_data.

    INSERT zpy_bom_data FROM TABLE @lt_bom_data.

  ENDMETHOD.

  METHOD fill_master_data1.
    DATA : lt_bom_data TYPE TABLE OF zpy_bom_data.

    APPEND VALUE #( stlnr = '00000025' matnr = '0010-00070B' version = 'V2' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0010-00346B' version = 'V2' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0010-00338B' version = 'V2' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0010-00090B' version = 'V2' createdby = 'E180954' ) TO lt_bom_data.

    INSERT zpy_bom_data FROM TABLE @lt_bom_data.

  ENDMETHOD.

  METHOD fill_master_data2.
    DATA : lt_bom_data TYPE TABLE OF zpy_bom_data.

     APPEND VALUE #( stlnr = '00000025' matnr = '0010-00070B' version = 'V3' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000026' matnr = '0010-00346B' version = 'V3' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000027' matnr = '0010-00338B' version = 'V3' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000028' matnr = '0010-00090B' version = 'V3' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000029' matnr = '0010-00446B' version = 'V3' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000030' matnr = '0010-00576B' version = 'V3' createdby = 'E180954' ) TO lt_bom_data.

      INSERT zpy_bom_data FROM TABLE @lt_bom_data.

  ENDMETHOD.


METHOD fill_master_data3.
    DATA : lt_bom_data TYPE TABLE OF zpy_bom_data.

     APPEND VALUE #( stlnr = '00000025' matnr = '0010-00070B' version = 'V4' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000026' matnr = '0010-00346B' version = 'V4' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000027' matnr = '0010-00338B' version = 'V4' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000028' matnr = '0010-00090B' version = 'V4' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000029' matnr = '0010-00446B' version = 'V4' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000030' matnr = '0010-00576B' version = 'V4' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000031' matnr = '0010-00676B' version = 'V4' createdby = 'E180954' ) TO lt_bom_data.

      INSERT zpy_bom_data FROM TABLE @lt_bom_data.

  ENDMETHOD.

  METHOD fill_transaction_data.
    DATA : lt_bom_data TYPE TABLE OF zpy_bom_data.

    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05178'  version = 'V1' posnr = '0010' menge =  1 meins = 'EA'  idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05178B'  version = 'V1' posnr = '0010' menge =  2 meins = 'EA'  idnrk = '0195-05178' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05126'  version = 'V1' posnr = '0020' menge =  1 meins = 'EA'  idnrk = '0010-00070B' createdby = 'E180954'  ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114' posnr = '0030' version = 'V1'  menge =  1 meins = 'EA'  idnrk = '0010-00070B' createdby = 'E180954'  ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114B' posnr = '0040' version = 'V1' menge =  2 meins = 'EA'  idnrk = '0195-05114'  createdby = 'E180954'  ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114W' posnr = '0050' version = 'V1'  menge =  3 meins = 'EA' idnrk = '0195-05114B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05202'  posnr = '0010' version = 'V1'  menge =  1 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05190' posnr = '0020' version = 'V1' menge =  5  meins = 'EA'  idnrk = '0010-00346B' createdby = 'E180954'  ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05190B' posnr = '0040'  version = 'V1' menge =  1 meins = 'EA' idnrk = '0195-05190' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05194' posnr = '0030'  version = 'V1' menge =  3 meins = 'EA'  idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.

    INSERT zpy_bom_data FROM TABLE @lt_bom_data.

  ENDMETHOD.
  METHOD fill_transaction_data1.
    DATA : lt_bom_data TYPE TABLE OF zpy_bom_data.

    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05178'   version = 'V2' posnr = '0010' menge = 1 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05178B'  version = 'V2' posnr = '0010' menge = 2 meins = 'EA' idnrk = '0195-05178' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05126'   version = 'V2' posnr = '0020' menge = 4 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05127'   version = 'V2' posnr = '0020' menge = 3 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114'   version = 'V2' posnr = '0030' menge = 3 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114B'  version = 'V2' posnr = '0040' menge = 5 meins = 'EA' idnrk = '0195-05114' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114W'  version = 'V2' posnr = '0050' menge = 1 meins = 'EA' idnrk = '0195-05114B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05115W'  version = 'V2' posnr = '0050' menge = 3 meins = 'EA' idnrk = '0195-05114B' createdby = 'E180954' ) TO lt_bom_data.

*    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05202'   version = 'V2' posnr = '0010' menge = 4 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05190'   version = 'V2' posnr = '0020' menge = 1 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05190B'  version = 'V2' posnr = '0040' menge = 1 meins = 'EA' idnrk = '0195-05190' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05194'   version = 'V2' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05202B'  version = 'V2' posnr = '0040' menge = 5 meins = 'EA' idnrk = '0195-05202' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05212B'  version = 'V2' posnr = '0040' menge = 5 meins = 'EA' idnrk = '0195-05202' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05192'   version = 'V2' posnr = '0020' menge = 1 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05193'   version = 'V2' posnr = '0030' menge = 2 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05198'   version = 'V2' posnr = '0040' menge = 1 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05198B'  version = 'V2' posnr = '0080' menge = 3 meins = 'EA' idnrk = '0195-05198' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05199'   version = 'V2' posnr = '0050' menge = 1 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05192B'  version = 'V2' posnr = '0060' menge = 6 meins = 'EA' idnrk = '0195-05192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05192C'  version = 'V2' posnr = '0090' menge = 2 meins = 'EA' idnrk = '0195-05192B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06192'   version = 'V2' posnr = '0020' menge = 9 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06193'   version = 'V2' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06198'   version = 'V2' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06198B'  version = 'V2' posnr = '0080' menge = 1 meins = 'EA' idnrk = '0195-06198' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06199'   version = 'V2' posnr = '0050' menge = 5 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06192B'  version = 'V2' posnr = '0060' menge = 2 meins = 'EA' idnrk = '0195-06192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06192C'  version = 'V2' posnr = '0090' menge = 6 meins = 'EA' idnrk = '0195-06192B' createdby = 'E180954' ) TO lt_bom_data.

    INSERT zpy_bom_data FROM TABLE @lt_bom_data.

  ENDMETHOD.


  METHOD fill_transaction_data2.
    DATA : lt_bom_data TYPE TABLE OF zpy_bom_data.

    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05178'   version = 'V3' posnr = '0010' menge = 1 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05178B'  version = 'V3' posnr = '0010' menge = 8 meins = 'EA' idnrk = '0195-05178' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05126'   version = 'V3' posnr = '0020' menge = 2 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05127'   version = 'V3' posnr = '0020' menge = 3 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114'   version = 'V3' posnr = '0030' menge = 5 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000025' matnr = '0195-05214'   version = 'V3' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114B'  version = 'V3' posnr = '0040' menge = 7 meins = 'EA' idnrk = '0195-05114' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114W'  version = 'V3' posnr = '0050' menge = 1 meins = 'EA' idnrk = '0195-05114B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05214W'  version = 'V3' posnr = '0050' menge = 4 meins = 'EA' idnrk = '0195-05114B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05115W'  version = 'V3' posnr = '0050' menge = 3 meins = 'EA' idnrk = '0195-05114B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05202'   version = 'V3' posnr = '0010' menge = 4 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05190'   version = 'V3' posnr = '0020' menge = 1 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05190B'  version = 'V3' posnr = '0040' menge = 6 meins = 'EA' idnrk = '0195-05190' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05194'   version = 'V3' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05294'   version = 'V3' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05202B'  version = 'V3' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0195-05202' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05212B'  version = 'V3' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0195-05202' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05222B'  version = 'V3' posnr = '0040' menge = 5 meins = 'EA' idnrk = '0195-05202' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000026' matnr = '0195-05232B'  version = 'V3' posnr = '0040' menge = 7 meins = 'EA' idnrk = '0195-05202' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000026' matnr = '0195-05232W'  version = 'V3' posnr = '0040' menge = 7 meins = 'EA' idnrk = '0195-05222B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05192'   version = 'V3' posnr = '0020' menge = 1 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05193'   version = 'V3' posnr = '0030' menge = 2 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05198'   version = 'V3' posnr = '0040' menge = 1 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05298'   version = 'V3' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05198B'  version = 'V3' posnr = '0080' menge = 5 meins = 'EA' idnrk = '0195-05198' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05199'   version = 'V3' posnr = '0050' menge = 4 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05192B'  version = 'V3' posnr = '0060' menge = 2 meins = 'EA' idnrk = '0195-05192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05292B'  version = 'V3' posnr = '0060' menge = 6 meins = 'EA' idnrk = '0195-05192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05192C'  version = 'V3' posnr = '0090' menge = 1 meins = 'EA' idnrk = '0195-05192B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05292C'  version = 'V3' posnr = '0090' menge = 3 meins = 'EA' idnrk = '0195-05192B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06192'   version = 'V3' posnr = '0020' menge = 5 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06193'   version = 'V3' posnr = '0030' menge = 4 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06198'   version = 'V3' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06198B'  version = 'V3' posnr = '0080' menge = 1 meins = 'EA' idnrk = '0195-06198' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06298B'  version = 'V3' posnr = '0080' menge = 3 meins = 'EA' idnrk = '0195-06198' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06199'   version = 'V3' posnr = '0050' menge = 3 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06192B'  version = 'V3' posnr = '0060' menge = 2 meins = 'EA' idnrk = '0195-06192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06192C'  version = 'V3' posnr = '0090' menge = 3 meins = 'EA' idnrk = '0195-06192B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06292C'  version = 'V3' posnr = '0090' menge = 1 meins = 'EA' idnrk = '0195-06192B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06392C'  version = 'V3' posnr = '0090' menge = 1 meins = 'EA' idnrk = '0195-06192C' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07192'   version = 'V3' posnr = '0020' menge = 1 meins = 'EA' idnrk = '0010-00446B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07193'   version = 'V3' posnr = '0030' menge = 2 meins = 'EA' idnrk = '0010-00446B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07198'   version = 'V3' posnr = '0040' menge = 1 meins = 'EA' idnrk = '0010-00446B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07198B'  version = 'V3' posnr = '0080' menge = 3 meins = 'EA' idnrk = '0195-05198' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07199'   version = 'V3' posnr = '0050' menge = 1 meins = 'EA' idnrk = '0010-00446B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07192B'  version = 'V3' posnr = '0060' menge = 6 meins = 'EA' idnrk = '0195-05192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07192C'  version = 'V3' posnr = '0090' menge = 2 meins = 'EA' idnrk = '0195-05192B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08192'   version = 'V3' posnr = '0020' menge = 9 meins = 'EA' idnrk = '0010-00576B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08193'   version = 'V3' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00576B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08198'   version = 'V3' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0010-00576B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08198B'  version = 'V3' posnr = '0080' menge = 1 meins = 'EA' idnrk = '0195-06198' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08199'   version = 'V3' posnr = '0050' menge = 5 meins = 'EA' idnrk = '0010-00576B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08192B'  version = 'V3' posnr = '0060' menge = 2 meins = 'EA' idnrk = '0195-06192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08192C'  version = 'V3' posnr = '0090' menge = 6 meins = 'EA' idnrk = '0195-06192B' createdby = 'E180954' ) TO lt_bom_data.

    INSERT zpy_bom_data FROM TABLE @lt_bom_data.

  ENDMETHOD.

METHOD fill_transaction_data3.
    DATA : lt_bom_data TYPE TABLE OF zpy_bom_data.

    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05178'   version = 'V4' posnr = '0010' menge = 1 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05178B'  version = 'V4' posnr = '0010' menge = 8 meins = 'EA' idnrk = '0195-05178' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05126'   version = 'V4' posnr = '0020' menge = 2 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05127'   version = 'V4' posnr = '0020' menge = 3 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114'   version = 'V4' posnr = '0030' menge = 5 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000025' matnr = '0195-05214'   version = 'V4' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00070B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114B'  version = 'V4' posnr = '0040' menge = 7 meins = 'EA' idnrk = '0195-05114' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05114W'  version = 'V4' posnr = '0050' menge = 1 meins = 'EA' idnrk = '0195-05114B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05214W'  version = 'V4' posnr = '0050' menge = 4 meins = 'EA' idnrk = '0195-05114B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000025' matnr = '0195-05115W'  version = 'V4' posnr = '0050' menge = 3 meins = 'EA' idnrk = '0195-05114B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05202'   version = 'V4' posnr = '0010' menge = 4 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05190'   version = 'V4' posnr = '0020' menge = 1 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05190B'  version = 'V4' posnr = '0040' menge = 6 meins = 'EA' idnrk = '0195-05190' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05194'   version = 'V4' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05294'   version = 'V4' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00346B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05202B'  version = 'V4' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0195-05202' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05212B'  version = 'V4' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0195-05202' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000026' matnr = '0195-05222B'  version = 'V4' posnr = '0040' menge = 5 meins = 'EA' idnrk = '0195-05202' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000026' matnr = '0195-05232B'  version = 'V4' posnr = '0040' menge = 7 meins = 'EA' idnrk = '0195-05202' createdby = 'E180954' ) TO lt_bom_data.
     APPEND VALUE #( stlnr = '00000026' matnr = '0195-05232W'  version = 'V4' posnr = '0040' menge = 7 meins = 'EA' idnrk = '0195-05222B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05192'   version = 'V4' posnr = '0020' menge = 1 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05193'   version = 'V4' posnr = '0030' menge = 2 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05198'   version = 'V4' posnr = '0040' menge = 1 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05298'   version = 'V4' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05198B'  version = 'V4' posnr = '0080' menge = 5 meins = 'EA' idnrk = '0195-05198' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05199'   version = 'V4' posnr = '0050' menge = 4 meins = 'EA' idnrk = '0010-00338B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05192B'  version = 'V4' posnr = '0060' menge = 2 meins = 'EA' idnrk = '0195-05192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05292B'  version = 'V4' posnr = '0060' menge = 6 meins = 'EA' idnrk = '0195-05192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05192C'  version = 'V4' posnr = '0090' menge = 1 meins = 'EA' idnrk = '0195-05192B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000027' matnr = '0195-05292C'  version = 'V4' posnr = '0090' menge = 3 meins = 'EA' idnrk = '0195-05192B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06192'   version = 'V4' posnr = '0020' menge = 5 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06193'   version = 'V4' posnr = '0030' menge = 4 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
*    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06198'   version = 'V4' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06198B'  version = 'V4' posnr = '0080' menge = 1 meins = 'EA' idnrk = '0195-06198' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06298B'  version = 'V4' posnr = '0080' menge = 3 meins = 'EA' idnrk = '0195-06198' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06199'   version = 'V4' posnr = '0050' menge = 3 meins = 'EA' idnrk = '0010-00090B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06192B'  version = 'V4' posnr = '0060' menge = 2 meins = 'EA' idnrk = '0195-06192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06192C'  version = 'V4' posnr = '0090' menge = 3 meins = 'EA' idnrk = '0195-06192B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06292C'  version = 'V4' posnr = '0090' menge = 1 meins = 'EA' idnrk = '0195-06192B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000028' matnr = '0195-06392C'  version = 'V4' posnr = '0090' menge = 1 meins = 'EA' idnrk = '0195-06192C' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07192'   version = 'V4' posnr = '0020' menge = 1 meins = 'EA' idnrk = '0010-00446B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07193'   version = 'V4' posnr = '0030' menge = 2 meins = 'EA' idnrk = '0010-00446B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07198'   version = 'V4' posnr = '0040' menge = 1 meins = 'EA' idnrk = '0010-00446B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07198B'  version = 'V4' posnr = '0080' menge = 3 meins = 'EA' idnrk = '0195-05198' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07199'   version = 'V4' posnr = '0050' menge = 1 meins = 'EA' idnrk = '0010-00446B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07192B'  version = 'V4' posnr = '0060' menge = 6 meins = 'EA' idnrk = '0195-05192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000029' matnr = '0195-07192C'  version = 'V4' posnr = '0090' menge = 2 meins = 'EA' idnrk = '0195-05192B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08192'   version = 'V4' posnr = '0020' menge = 9 meins = 'EA' idnrk = '0010-00576B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08193'   version = 'V4' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00576B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08198'   version = 'V4' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0010-00576B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08198B'  version = 'V4' posnr = '0080' menge = 1 meins = 'EA' idnrk = '0195-06198' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08199'   version = 'V4' posnr = '0050' menge = 5 meins = 'EA' idnrk = '0010-00576B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08192B'  version = 'V4' posnr = '0060' menge = 2 meins = 'EA' idnrk = '0195-06192' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000030' matnr = '0195-08192C'  version = 'V4' posnr = '0090' menge = 6 meins = 'EA' idnrk = '0195-06192B' createdby = 'E180954' ) TO lt_bom_data.

    APPEND VALUE #( stlnr = '00000031' matnr = '0195-09192'   version = 'V4' posnr = '0020' menge = 9 meins = 'EA' idnrk = '0010-00676B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000031' matnr = '0195-09193'   version = 'V4' posnr = '0030' menge = 1 meins = 'EA' idnrk = '0010-00676B' createdby = 'E180954' ) TO lt_bom_data.
    APPEND VALUE #( stlnr = '00000031' matnr = '0195-09198'   version = 'V4' posnr = '0040' menge = 3 meins = 'EA' idnrk = '0010-00676B' createdby = 'E180954' ) TO lt_bom_data.

    INSERT zpy_bom_data FROM TABLE @lt_bom_data.

  ENDMETHOD.

  METHOD flush.
    DELETE FROM : zpy_bom_data.
  ENDMETHOD.
ENDCLASS.
