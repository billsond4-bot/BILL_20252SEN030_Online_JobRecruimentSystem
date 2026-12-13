/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : verify_security.sql
===========================================================
*/


SELECT
    USERNAME,
    ACCOUNT_STATUS
FROM DBA_USERS
ORDER BY USERNAME;


SELECT
    ROLE,
    DEFAULT_ROLE
FROM USER_ROLE_PRIVS;


SELECT
    GRANTEE,
    TABLE_NAME,
    PRIVILEGE
FROM USER_TAB_PRIVS
ORDER BY GRANTEE, TABLE_NAME;


SELECT
    GRANTEE,
    PRIVILEGE
FROM USER_SYS_PRIVS
ORDER BY GRANTEE;


SELECT
    ROLE,
    PRIVILEGE
FROM ROLE_SYS_PRIVS
WHERE ROLE = 'EMPLOYEE_ROLE';


SELECT
    ROLE,
    TABLE_NAME,
    PRIVILEGE
FROM ROLE_TAB_PRIVS
WHERE ROLE = 'EMPLOYEE_ROLE';


SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
