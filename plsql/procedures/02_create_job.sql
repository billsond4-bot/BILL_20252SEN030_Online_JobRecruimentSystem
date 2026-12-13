/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 02_create_job.sql
Description : Creates a new job opening.
============================================================
*/

CREATE OR REPLACE PROCEDURE proc_create_job (
    p_job_opening_id IN JOB_OPENING.JOB_OPENING_ID%TYPE,
    p_title          IN JOB_OPENING.TITLE%TYPE,
    p_department_id  IN JOB_OPENING.DEPARTMENT_ID%TYPE,
    p_status         IN JOB_OPENING.STATUS%TYPE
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
        p_job_opening_id,
        p_title,
        p_department_id,
        SYSDATE,
        p_status
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Job opening created successfully.');

EXCEPTION

    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Job Opening ID already exists.');

    WHEN VALUE_ERROR THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Invalid data entered.');

    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);

END proc_create_job;
/
