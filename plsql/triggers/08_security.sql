/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : 08_security.sql
===========================================================
*/



BEGIN
    EXECUTE IMMEDIATE 'DROP ROLE EMPLOYEE_ROLE';

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE <> -1919 THEN
            RAISE;
        END IF;
END;
/

CREATE ROLE EMPLOYEE_ROLE;




GRANT SELECT, INSERT, UPDATE, DELETE
ON EMPLOYEES
TO EMPLOYEE_ROLE;


GRANT SELECT
ON HOLIDAYS
TO EMPLOYEE_ROLE;


GRANT SELECT
ON AUDIT_LOG
TO EMPLOYEE_ROLE;




REVOKE EXECUTE ON DBMS_SQL
FROM EMPLOYEE_ROLE;



CREATE OR REPLACE PROCEDURE SEARCH_EMPLOYEE
(
    P_EMPLOYEE_ID IN NUMBER
)

IS

    V_NAME VARCHAR2(100);


BEGIN


    SELECT EMPLOYEE_NAME
    INTO V_NAME

    FROM EMPLOYEES

    WHERE EMPLOYEE_ID = P_EMPLOYEE_ID;


    DBMS_OUTPUT.PUT_LINE
    (
        'Employee Name: ' || V_NAME
    );


EXCEPTION

    WHEN NO_DATA_FOUND THEN

        DBMS_OUTPUT.PUT_LINE
        (
            'Employee not found'
        );


    WHEN OTHERS THEN

        DBMS_OUTPUT.PUT_LINE
        (
            'Error occurred'
        );


END;
/

SHOW ERRORS;




SET SERVEROUTPUT ON;


BEGIN

    SEARCH_EMPLOYEE(1);

END;
/


SELECT
    ROLE,
    PRIVILEGE

FROM ROLE_SYS_PRIVS

WHERE ROLE='EMPLOYEE_ROLE';



SELECT
    GRANTEE,
    TABLE_NAME,
    PRIVILEGE

FROM USER_TAB_PRIVS
WHERE GRANTEE='EMPLOYEE_ROLE';



SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
