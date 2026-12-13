/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : verify_audit.sql
===========================================================
*/

SELECT
    AUDIT_ID,
    USER_NAME,
    ACTION_DATE,
    ACTION_TIME,
    TABLE_NAME,
    OPERATION,
    RESULT,
    MESSAGE
FROM AUDIT_LOG
ORDER BY AUDIT_ID;


SELECT
    RESULT,
    COUNT(*) AS TOTAL
FROM AUDIT_LOG
GROUP BY RESULT;


SELECT
    OPERATION,
    RESULT,
    COUNT(*) AS TOTAL
FROM AUDIT_LOG
GROUP BY OPERATION, RESULT
ORDER BY OPERATION;


SELECT
    USER_NAME,
    MAX(ACTION_TIME) AS LAST_ACTION
FROM AUDIT_LOG
GROUP BY USER_NAME;


SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
