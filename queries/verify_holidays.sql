/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : verify_holidays.sql
===========================================================
*/

SELECT
    HOLIDAY_ID,
    HOLIDAY_NAME,
    HOLIDAY_DATE,
    DESCRIPTION
FROM HOLIDAYS
ORDER BY HOLIDAY_DATE;


SELECT
    HOLIDAY_NAME,
    HOLIDAY_DATE
FROM HOLIDAYS
WHERE HOLIDAY_DATE BETWEEN
      TRUNC(ADD_MONTHS(SYSDATE,1),'MM')
  AND LAST_DAY(ADD_MONTHS(SYSDATE,1));


SELECT
    COUNT(*) AS TOTAL_HOLIDAYS
FROM HOLIDAYS;


SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
