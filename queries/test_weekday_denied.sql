/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : test_weekday_denied.sql
===========================================================
*/

SET SERVEROUTPUT ON;


SELECT 
    TO_CHAR(SYSDATE,'DAY') AS TODAY
FROM DUAL;


BEGIN

    INSERT INTO EMPLOYEES
    (
        EMPLOYEE_ID,
        EMPLOYEE_NAME,
        POSITION
    )
    VALUES
    (
        102,
        'Test Weekday',
        'Developer'
    );


EXCEPTION

    WHEN OTHERS THEN

        DBMS_OUTPUT.PUT_LINE(SQLERRM);

END;
/

SELECT
    *
FROM AUDIT_LOG
ORDER BY AUDIT_ID DESC;


SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
