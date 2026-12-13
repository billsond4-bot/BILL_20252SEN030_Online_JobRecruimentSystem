/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : test_privilege_denied.sql
===========================================================
*/


SELECT
    USER
FROM DUAL;


SELECT
    SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;



-- Run this part using a user without EMPLOYEES privileges

INSERT INTO EMPLOYEES
(
    EMPLOYEE_ID,
    EMPLOYEE_NAME,
    POSITION
)
VALUES
(
    105,
    'Unauthorized User',
    'Tester'
);



-- Check privileges

SELECT
    *
FROM USER_TAB_PRIVS;



SELECT
    *
FROM USER_ROLE_PRIVS;
/
