/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 03_apply_for_job.sql
Description : Submit job application
============================================================
*/


CREATE OR REPLACE PROCEDURE proc_apply_for_job
(
    p_application_id OUT APPLICATION.APPLICATION_ID%TYPE,
    p_candidate_id   IN APPLICATION.CANDIDATE_ID%TYPE,
    p_job_id         IN APPLICATION.JOB_OPENING_ID%TYPE,
    p_message        OUT VARCHAR2
)

IS

BEGIN

    SELECT NVL(MAX(application_id),0)+1
    INTO p_application_id
    FROM APPLICATION;


    INSERT INTO APPLICATION
    (
        application_id,
        candidate_id,
        job_opening_id,
        applied_at,
        status
    )

    VALUES

    (
        p_application_id,
        p_candidate_id,
        p_job_id,
        SYSDATE,
        'PENDING'
    );


    COMMIT;


    p_message := 'Application submitted successfully';


EXCEPTION


    WHEN DUP_VAL_ON_INDEX THEN

        ROLLBACK;

        p_message := 'Application already exists';



    WHEN NO_DATA_FOUND THEN

        ROLLBACK;

        p_message := 'Candidate or job not found';



    WHEN OTHERS THEN

        ROLLBACK;

        p_message := 'Application failed: '||SQLERRM;


END proc_apply_for_job;
/
