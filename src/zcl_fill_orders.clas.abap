CLASS zcl_fill_orders DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FILL_ORDERS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA: lt_orders TYPE TABLE OF zorders.

    DELETE FROM zorders.

    lt_orders = VALUE #(
      ( id = '1' creationdate = '20250501' )
      ( id = '2' creationdate = '20250502'  )
      ( id = '3' creationdate = '20250503' )
    ).

    INSERT zorders FROM TABLE @lt_orders.

    out->write( sy-dbcnt ).



    DATA: lt_orderitems TYPE TABLE OF zorderitems.

    DELETE FROM zorderitems.

    lt_orderitems = VALUE #(
      ( orderid = '1' pos = '1' item = 'Apple' amount = '5' )
      ( orderid = '1' pos = '2' item = 'Banana' amount = '5' )
      ( orderid = '1' pos = '3' item = 'Orange Juice' amount = '2' )

      ( orderid = '2' pos = '1' item = 'Orange' amount = '10' )
      ( orderid = '2' pos = '2' item = 'Apple' amount = '5' )

      ( orderid = '3' pos = '1' item = 'Bottle Water' amount = '5' )
    ).

    INSERT zorderitems FROM TABLE @lt_orderitems.

    out->write( sy-dbcnt ).







  ENDMETHOD.
ENDCLASS.
