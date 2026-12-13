/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : 03_holiday_function.sql


Restricted days:
1. Monday to Friday
2. Any holiday stored in the HOLIDAYS table that falls
   within the upcoming month.



BEGIN
    EXECUTE IMMEDIATE 'DROP FUNCTION IS_RESTRICTED_DAY';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/


CREATE OR REPLACE FUNCTION IS_RESTRICTED_DAY
RETURN BOOLEAN
IS
    v_day_name      VARCHAR2(20);
    v_count         NUMBER;

    -- First day of the upcoming month
    v_start_month   DATE := TRUNC(ADD_MONTHS(SYSDATE,1),'MM');

    -- Last day of the upcoming month
    v_end_month     DATE := LAST_DAY(ADD_MONTHS(SYSDATE,1));

BEGIN

    
    v_day_name :=
        TRIM(
            TO_CHAR(
                SYSDATE,
                'DAY',
                'NLS_DATE_LANGUAGE=ENGLISH'
            )
        );

    IF v_day_name IN
    (
        'MONDAY',
        'TUESDAY',
        'WEDNESDAY',
        'THURSDAY',
        'FRIDAY'
    )
    THEN
        RETURN TRUE;
    END IF;

    
    SELECT COUNT(*)
    INTO v_count
    FROM HOLIDAYS
    WHERE TRUNC(HOLIDAY_DATE)=TRUNC(SYSDATE)
      AND HOLIDAY_DATE BETWEEN
            v_start_month
        AND v_end_month;

    IF v_count > 0 THEN
        RETURN TRUE;
    END IF;

    

    RETURN FALSE;

EXCEPTION

    WHEN OTHERS THEN
        RETURN TRUE;

END;
/

SHOW ERRORS;


SET SERVEROUTPUT ON;

DECLARE
BEGIN

    IF IS_RESTRICTED_DAY THEN
        DBMS_OUTPUT.PUT_LINE('TODAY IS A RESTRICTED DAY');
    ELSE
        DBMS_OUTPUT.PUT_LINE('TODAY IS ALLOWED');
    END IF;

END;
/


PROMPT
PROMPT Holidays in Upcoming Month
PROMPT --------------------------

COLUMN HOLIDAY_NAME FORMAT A25

SELECT
    HOLIDAY_ID,
    HOLIDAY_NAME,
    HOLIDAY_DATE
FROM HOLIDAYS
WHERE HOLIDAY_DATE BETWEEN
      TRUNC(ADD_MONTHS(SYSDATE,1),'MM')
  AND LAST_DAY(ADD_MONTHS(SYSDATE,1))
ORDER BY HOLIDAY_DATE;


PROMPT
PROMPT Current PDB
PROMPT -------------------

SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
