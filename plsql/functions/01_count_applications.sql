/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 01_count_applications.sql
Description : Returns the number of applications for a job.
============================================================
*/

CREATE OR REPLACE FUNCTION func_count_applications (
    p_job_opening_id IN APPLICATION.JOB_OPENING_ID%TYPE
)
RETURN NUMBER
IS
    v_total NUMBER;
BEGIN

    SELECT COUNT(*)
    INTO v_total
    FROM APPLICATION
    WHERE JOB_OPENING_ID = p_job_opening_id;

    RETURN v_total;

EXCEPTION

    WHEN NO_DATA_FOUND THEN
        RETURN 0;

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        RETURN NULL;

END func_count_applications;
/
