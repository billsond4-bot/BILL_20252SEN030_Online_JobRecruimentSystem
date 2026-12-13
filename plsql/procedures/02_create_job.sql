/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 02_create_job_opening.sql

Description :
Creates a new job opening.
============================================================
*/


CREATE OR REPLACE PROCEDURE proc_create_job_opening
(
    p_job_id        IN JOB_OPENING.JOB_OPENING_ID%TYPE,
    p_title         IN JOB_OPENING.TITLE%TYPE,
    p_department_id IN JOB_OPENING.DEPARTMENT_ID%TYPE,
    p_status        IN JOB_OPENING.STATUS%TYPE,
    p_message       OUT VARCHAR2
)

IS

BEGIN


    INSERT INTO JOB_OPENING
    (
        job_opening_id,
        title,
        department_id,
        created_at,
        status
    )

    VALUES

    (
        p_job_id,
        p_title,
        p_department_id,
        SYSDATE,
        p_status
    );


    COMMIT;


    p_message := 'Job opening created successfully';



EXCEPTION


    WHEN DUP_VAL_ON_INDEX THEN

        ROLLBACK;

        p_message := 'Job opening already exists';



    WHEN VALUE_ERROR THEN

        ROLLBACK;

        p_message := 'Invalid job information';



    WHEN OTHERS THEN

        ROLLBACK;

        p_message := 'Job creation failed: '
                     || SQLERRM;



END proc_create_job_opening;
/
