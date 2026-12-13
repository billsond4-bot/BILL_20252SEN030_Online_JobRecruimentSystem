/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 06_process_pending_applications.sql

Description :
Explicit cursor with bulk processing to handle multiple
pending job applications.

Business Question:
Which process in the system must handle many rows,
and when is bulk processing faster than one row at a time?

============================================================
*/

CURSOR cur_pending_applications IS
SELECT
    APPLICATION_ID,
    CANDIDATE_ID,
    JOB_OPENING_ID,
    STATUS
FROM APPLICATION
WHERE STATUS = 'PENDING';


EXCEPTION

WHEN NO_DATA_FOUND THEN

    DBMS_OUTPUT.PUT_LINE(
    'No pending applications found'
    );


WHEN OTHERS THEN

    DBMS_OUTPUT.PUT_LINE(
    'Processing failed: ' || SQLERRM
    );

