/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : audit_log_queries.sql
===========================================================
*/

SELECT *
FROM AUDIT_LOG
ORDER BY AUDIT_ID;


SELECT
    USER_NAME,
    OPERATION,
    RESULT,
    ACTION_DATE,
    ACTION_TIME,
    MESSAGE
FROM AUDIT_LOG
ORDER BY ACTION_TIME DESC;


SELECT
    OPERATION,
    RESULT,
    COUNT(*) AS TOTAL_ATTEMPTS
FROM AUDIT_LOG
GROUP BY OPERATION, RESULT;


SELECT
    USER_NAME,
    COUNT(*) AS TOTAL_ACTIONS
FROM AUDIT_LOG
GROUP BY USER_NAME;


SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
