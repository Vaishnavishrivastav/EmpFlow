* Employee Management System - Academic Project

TYPES: BEGIN OF emp_struct,
         emp_id TYPE i,
         emp_name TYPE string,
         dept TYPE string,
         salary TYPE i,
       END OF emp_struct.

DATA: emp_table TYPE TABLE OF emp_struct,
      emp_wa TYPE emp_struct.

* Sample data
emp_wa-emp_id = 101.
emp_wa-emp_name = 'Amit'.
emp_wa-dept = 'IT'.
emp_wa-salary = 50000.
APPEND emp_wa TO emp_table.

LOOP AT emp_table INTO emp_wa.
  IF emp_wa-salary > 40000.
    WRITE: emp_wa-emp_name, emp_wa-dept, emp_wa-salary.
  ENDIF.
ENDLOOP.
