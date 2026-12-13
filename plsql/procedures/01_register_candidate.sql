/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 01_register_candidate.sql

Description :
Registers a new candidate into the recruitment system.
============================================================
*/


CREATE OR REPLACE PROCEDURE proc_register_candidate
(
    p_candidate_id IN CANDIDATE.CANDIDATE_ID%TYPE,
    p_full_name    IN CANDIDATE.FULL_NAME%TYPE,
    p_email        IN CANDIDATE.EMAIL%TYPE,
    p_message      OUT VARCHAR2
)

IS

BEGIN

    INSERT INTO CANDIDATE
    (
        candidate_id,
        full_name,
        email,
        registered_at
    )

    VALUES

    (
        p_candidate_id,
        p_full_name,
        p_email,
        SYSDATE
    );


    COMMIT;


    p_message := 'Candidate registered successfully';


EXCEPTION


    WHEN DUP_VAL_ON_INDEX THEN

        ROLLBACK;

        p_message := 'Candidate already exists';



    WHEN VALUE_ERROR THEN

        ROLLBACK;

        p_message := 'Invalid candidate information';



    WHEN OTHERS THEN

        ROLLBACK;

        p_message := 'Registration failed: '
                     || SQLERRM;


END proc_register_candidate;
/
