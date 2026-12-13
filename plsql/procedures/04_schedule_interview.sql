/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 04_schedule_interview.sql
Description : Schedules an interview for a job application.
============================================================
*/

CREATE OR REPLACE PROCEDURE proc_schedule_interview (
    p_interview_id      IN INTERVIEW.INTERVIEW_ID%TYPE,
    p_application_id    IN INTERVIEW.APPLICATION_ID%TYPE,
    p_interviewer       IN INTERVIEW.INTERVIEWER%TYPE,
    p_score             IN INTERVIEW.SCORE%TYPE,
    p_interviewed_at    IN INTERVIEW.INTERVIEWED_AT%TYPE
)
IS
BEGIN

    INSERT INTO INTERVIEW
    (
        interview_id,
        application_id,
        interviewer,
        score,
        interviewed_at
    )
    VALUES
    (
        p_interview_id,
        p_application_id,
        p_interviewer,
        p_score,
        p_interviewed_at
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Interview scheduled successfully.');

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Interview ID already exists.');

    WHEN VALUE_ERROR THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Invalid data entered.');

    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);

END proc_schedule_interview;
/
