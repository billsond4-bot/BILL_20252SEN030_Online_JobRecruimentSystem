/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 03_apply_for_job.sql
Description : Allows a candidate to apply for a job.
============================================================
*/

CREATE OR REPLACE PROCEDURE proc_apply_for_job (
    p_application_id    IN APPLICATION.APPLICATION_ID%TYPE,
    p_candidate_id      IN APPLICATION.CANDIDATE_ID%TYPE,
    p_job_opening_id    IN APPLICATION.JOB_OPENING_ID%TYPE,
    p_status            IN APPLICATION.STATUS%TYPE,
    p_candidate_rating  IN APPLICATION.CANDIDATE_RATING%TYPE
)
IS
BEGIN

    INSERT INTO APPLICATION
    (
        application_id,
        candidate_id,
        job_opening_id,
        applied_at,
        status,
        candidate_rating
    )
    VALUES
    (
        p_application_id,
        p_candidate_id,
        p_job_opening_id,
        SYSDATE,
        p_status,
        p_candidate_rating
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Application submitted successfully.');

EXCEPTION

    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Application ID already exists.');

    WHEN VALUE_ERROR THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Invalid value entered.');

    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);

END proc_apply_for_job;
/
