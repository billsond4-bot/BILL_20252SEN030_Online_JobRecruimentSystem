/*
===============================================================================
File Name   : test_privilege_denied.sql
Project     : Database Security - Holiday Access Control
Author      : Bill Frazer Elia
Student ID  : 20252SEN030
Database    : Oracle Database 26ai Free
Schema      : BILL_ADMIN

Description :
Tests that a user without sufficient privileges cannot modify
the HOLIDAYS table.

Expected Result:
ORA-01031: insufficient privileges
===============================================================================
*/

SET SERVEROUTPUT ON;

PROMPT ==========================================================
PROMPT TEST: PRIVILEGE DENIED ON HOLIDAYS TABLE
PROMPT ==========================================================

PROMPT
PROMPT Login as a user WITHOUT INSERT privilege.
PROMPT Example:
PROMPT CONNECT TEST_USER/password

PROMPT
PROMPT Attempting to insert into HOLIDAYS...

INSERT INTO HOLIDAYS
(
    HOLIDAY_ID,
    HOLIDAY_NAME,
    HOLIDAY_DATE
)
VALUES
(
    999,
    'Unauthorized Test Holiday',
    DATE '2026-12-25'
);

COMMIT;

PROMPT
PROMPT ==========================================================
PROMPT EXPECTED RESULT
PROMPT ==========================================================
PROMPT ORA-01031: insufficient privileges
PROMPT Access to HOLIDAYS table is denied.
PROMPT Database security is working correctly.
PROMPT ==========================================================

ROLLBACK;
