/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 04_schedule_interview.sql
Description : Schedule candidate interview
============================================================
*/


CREATE OR REPLACE PROCEDURE proc_schedule_interview
(
    p_interview_id OUT INTERVIEW.INTERVIEW_ID%TYPE,
    p_application_id IN INTERVIEW.APPLICATION_ID%TYPE,
    p_interviewer IN INTERVIEW.INTERVIEWER%TYPE,
    p_score IN INTERVIEW.SCORE%TYPE,
    p_message OUT VARCHAR2
)

IS

BEGIN


    SELECT NVL(MAX(interview_id),0)+1
    INTO p_interview_id
    FROM INTERVIEW;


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
        SYSDATE
    );


    COMMIT;


    p_message := 'Interview scheduled successfully';



EXCEPTION


    WHEN DUP_VAL_ON_INDEX THEN

        ROLLBACK;

        p_message := 'Interview already exists';



    WHEN OTHERS THEN

        ROLLBACK;

        p_message := 'Interview scheduling failed: '
                     ||SQLERRM;


END proc_schedule_interview;
/
