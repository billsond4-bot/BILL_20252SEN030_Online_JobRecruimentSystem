/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 03_check_job_status.sql

Description :
Checks whether a job opening is available.
============================================================
*/


CREATE OR REPLACE FUNCTION func_check_job_status
(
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



    WHEN VALUE_ERROR THEN

        RETURN 'INVALID JOB ID';



    WHEN OTHERS THEN

        RETURN 'ERROR CHECKING STATUS';



END func_check_job_status;
/
