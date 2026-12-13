/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 01_recruitment_pkg.sql
Description : Recruitment system package.
============================================================
*/


------------------------------------------------------------
-- PACKAGE SPECIFICATION
------------------------------------------------------------

CREATE OR REPLACE PACKAGE pkg_recruitment
IS

    -- Register candidate
    PROCEDURE register_candidate (
        p_candidate_id IN CANDIDATE.CANDIDATE_ID%TYPE,
        p_full_name    IN CANDIDATE.FULL_NAME%TYPE,
        p_email        IN CANDIDATE.EMAIL%TYPE
    );


    -- Create job opening
    PROCEDURE create_job (
        p_job_id        IN JOB_OPENING.JOB_OPENING_ID%TYPE,
        p_title         IN JOB_OPENING.TITLE%TYPE,
        p_department_id IN JOB_OPENING.DEPARTMENT_ID%TYPE,
        p_status        IN JOB_OPENING.STATUS%TYPE
    );


    -- Apply for job
    PROCEDURE apply_job (
        p_application_id IN APPLICATION.APPLICATION_ID%TYPE,
        p_candidate_id   IN APPLICATION.CANDIDATE_ID%TYPE,
        p_job_id         IN APPLICATION.JOB_OPENING_ID%TYPE
    );


    -- Count applications
    FUNCTION count_applications (
        p_job_id IN APPLICATION.JOB_OPENING_ID%TYPE
    )
    RETURN NUMBER;


END pkg_recruitment;
/
