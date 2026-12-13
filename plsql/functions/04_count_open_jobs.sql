/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 04_count_open_jobs.sql
Description : Returns the total number of open jobs.
============================================================
*/

CREATE OR REPLACE FUNCTION func_count_open_jobs
RETURN NUMBER
IS
    v_total NUMBER;
BEGIN

    SELECT COUNT(*)
    INTO v_total
    FROM JOB_OPENING
    WHERE STATUS = 'OPEN';

    RETURN v_total;

EXCEPTION

    WHEN OTHERS THEN
        RETURN NULL;

END func_count_open_jobs;
/
