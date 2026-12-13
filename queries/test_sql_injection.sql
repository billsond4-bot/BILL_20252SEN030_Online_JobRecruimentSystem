/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : test_sql_injection.sql
===========================================================
*/

SET SERVEROUTPUT ON;


BEGIN

    SEARCH_EMPLOYEE
    (
        '1 OR 1=1'
    );


EXCEPTION

    WHEN OTHERS THEN

        DBMS_OUTPUT.PUT_LINE
        (
            'SQL Injection attempt blocked'
        );

        DBMS_OUTPUT.PUT_LINE
        (
            SQLERRM
        );

END;
/

SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
