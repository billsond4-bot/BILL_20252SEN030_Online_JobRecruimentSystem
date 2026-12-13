/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 03_get_job_status.sql
Description : Returns the status of a job opening.
============================================================
*/

CREATE OR REPLACE FUNCTION func_get_job_status (
    p_job_opening_id IN JOB_OPENING.JOB_OPENING_ID%TYPE
)
RETURN VARCHAR2
IS
    v_status JOB_OPENING.STATUS%TYPE;
BEGIN

    SELECT STATUS
    INTO v_status
    FROM JOB_OPENING
    WHERE JOB_OPENING_ID = p_job_opening_id;

    RETURN v_status;

EXCEPTION

    WHEN NO_DATA_FOUND THEN
        RETURN 'JOB NOT FOUND';

    WHEN OTHERS THEN
        RETURN SQLERRM;

END func_get_job_status;
/
