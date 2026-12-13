/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : test_weekend_allowed.sql
===========================================================
*/

SET SERVEROUTPUT ON;


SELECT 
    TO_CHAR(SYSDATE,'DAY') AS TODAY
FROM DUAL;


INSERT INTO EMPLOYEES
(
    EMPLOYEE_ID,
    EMPLOYEE_NAME,
    POSITION
)
VALUES
(
    103,
    'Test Weekend',
    'Developer'
);


COMMIT;


SELECT
    *
FROM EMPLOYEES
WHERE EMPLOYEE_ID = 103;


SELECT
    *
FROM AUDIT_LOG
ORDER BY AUDIT_ID DESC;


SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
