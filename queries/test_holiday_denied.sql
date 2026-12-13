/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : test_holiday_denied.sql
===========================================================
*/

SET SERVEROUTPUT ON;


SELECT
    HOLIDAY_NAME,
    HOLIDAY_DATE
FROM HOLIDAYS
ORDER BY HOLIDAY_DATE;



INSERT INTO HOLIDAYS
(
    HOLIDAY_NAME,
    HOLIDAY_DATE,
    DESCRIPTION
)
VALUES
(
    'Test Holiday',
    SYSDATE,
    'Holiday trigger test'
);



BEGIN

    INSERT INTO EMPLOYEES
    (
        EMPLOYEE_ID,
        EMPLOYEE_NAME,
        POSITION
    )
    VALUES
    (
        104,
        'Test Holiday User',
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
