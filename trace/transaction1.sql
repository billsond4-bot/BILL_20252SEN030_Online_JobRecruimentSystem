/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : transaction1.sql
===========================================================
*/


ALTER SESSION SET SQL_TRACE = TRUE;


INSERT INTO EMPLOYEES
(
    EMPLOYEE_ID,
    EMPLOYEE_NAME,
    POSITION
)
VALUES
(
    101,
    'John Smith',
    'Developer'
);


COMMIT;


ALTER SESSION SET SQL_TRACE = FALSE;


SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
