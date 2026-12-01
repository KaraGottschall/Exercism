CLASS zcl_itab_aggregation DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES group TYPE c LENGTH 1.

    TYPES: BEGIN OF initial_numbers_type,
             group  TYPE group,
             number TYPE i,
           END OF initial_numbers_type,
           initial_numbers TYPE STANDARD TABLE OF initial_numbers_type WITH EMPTY KEY.

    TYPES: BEGIN OF aggregated_data_type,
             group   TYPE group,
             count   TYPE i,
             sum     TYPE i,
             min     TYPE i,
             max     TYPE i,
             average TYPE f,
           END OF aggregated_data_type,
           aggregated_data TYPE STANDARD TABLE OF aggregated_data_type WITH EMPTY KEY.

    METHODS perform_aggregation
      IMPORTING
        initial_numbers TYPE initial_numbers
      RETURNING
        VALUE(aggregated_data) TYPE aggregated_data.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.


CLASS zcl_itab_aggregation IMPLEMENTATION.

  METHOD perform_aggregation.

    LOOP AT initial_numbers INTO DATA(row).

      IF line_index( aggregated_data[ group = row-group ] ) = 0.

        DATA(result) = VALUE aggregated_data_type(
          group = row-group
          min   = row-number
          max   = row-number
        ).

        LOOP AT initial_numbers INTO DATA(member)
          WHERE group = row-group.

          result-count = result-count + 1.
          result-sum = result-sum + member-number.

          IF member-number < result-min.
            result-min = member-number.
          ENDIF.

          IF member-number > result-max.
            result-max = member-number.
          ENDIF.

        ENDLOOP.

        result-average = result-sum / result-count.

        APPEND result TO aggregated_data.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.