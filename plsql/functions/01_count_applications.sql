/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 01_count_job_applications.sql

Description :
Counts the number of applications received for a job opening.
============================================================
*/


CREATE OR REPLACE FUNCTION func_count_job_applications
(
    p_job_opening_id IN JOB_OPENING.JOB_OPENING_ID%TYPE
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



    WHEN VALUE_ERROR THEN

        RETURN -1;



    WHEN OTHERS THEN

        RETURN -1;



END func_count_job_applications;
/
