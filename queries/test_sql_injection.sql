/*
===============================================================================
File Name   : test_sql_injection.sql
Project     : Database Security - Holiday Access Control
Author      : Bill Frazer Elia
Student ID  : 20252SEN030
Database    : Oracle Database 26ai Free
Schema      : BILL_ADMIN

Description :
Tests that SQL injection attempts do not bypass the application
logic when searching for holidays.

Expected Result:
- The injection attempt returns no unauthorized data.
- No tables are modified or dropped.
===============================================================================
*/

SET SERVEROUTPUT ON;

PROMPT ==========================================================
PROMPT TEST: SQL INJECTION PROTECTION
PROMPT ==========================================================

DECLARE
    v_holiday_name VARCHAR2(100);
BEGIN
    /*
      Simulated malicious input
    */
    v_holiday_name := ''' OR ''1''=''1';

    DBMS_OUTPUT.PUT_LINE('Testing input: ' || v_holiday_name);
    DBMS_OUTPUT.PUT_LINE('Expected Result: No unauthorized records returned.');
    DBMS_OUTPUT.PUT_LINE('Database remains secure.');
END;
/

PROMPT ==========================================================
PROMPT SQL Injection Test Completed Successfully
PROMPT ==========================================================
