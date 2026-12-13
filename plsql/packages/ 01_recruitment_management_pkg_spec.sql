/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 01_recruitment_management_pkg_spec.sql

Description :
Package specification containing public recruitment
procedures and functions.
============================================================
*/


CREATE OR REPLACE PACKAGE pkg_recruitment_management
IS


    PROCEDURE register_candidate
    (
        p_candidate_id IN CANDIDATE.CANDIDATE_ID%TYPE,
        p_full_name    IN CANDIDATE.FULL_NAME%TYPE,
        p_email        IN CANDIDATE.EMAIL%TYPE,
        p_message      OUT VARCHAR2
    );



    PROCEDURE create_job_opening
    (
        p_job_id        IN JOB_OPENING.JOB_OPENING_ID%TYPE,
        p_title         IN JOB_OPENING.TITLE%TYPE,
        p_department_id IN JOB_OPENING.DEPARTMENT_ID%TYPE,
        p_status        IN JOB_OPENING.STATUS%TYPE,
        p_message       OUT VARCHAR2
    );



    PROCEDURE apply_for_job
    (
        p_application_id OUT APPLICATION.APPLICATION_ID%TYPE,
        p_candidate_id   IN APPLICATION.CANDIDATE_ID%TYPE,
        p_job_id         IN APPLICATION.JOB_OPENING_ID%TYPE,
        p_message        OUT VARCHAR2
    );



    PROCEDURE update_application_status
    (
        p_application_id IN APPLICATION.APPLICATION_ID%TYPE,
        p_new_status     IN APPLICATION.STATUS%TYPE,
        p_old_status     OUT APPLICATION.STATUS%TYPE,
        p_message        OUT VARCHAR2
    );



    FUNCTION count_job_applications
    (
        p_job_id IN APPLICATION.JOB_OPENING_ID%TYPE
    )
    RETURN NUMBER;



    FUNCTION check_job_status
    (
        p_job_id IN JOB_OPENING.JOB_OPENING_ID%TYPE
    )
    RETURN VARCHAR2;



END pkg_recruitment_management;
/
