/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : transaction2.sql
===========================================================
*/


ALTER SESSION SET SQL_TRACE = TRUE;


UPDATE EMPLOYEES
SET POSITION = 'Senior Developer'
WHERE EMPLOYEE_ID = 101;


COMMIT;


ALTER SESSION SET SQL_TRACE = FALSE;


SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
