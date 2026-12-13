/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 02_recruitment_management_pkg_body.sql

Description :
Package body implementing recruitment operations.
Contains private validation procedures.
============================================================
*/


CREATE OR REPLACE PACKAGE BODY pkg_recruitment_management
IS


------------------------------------------------------------
-- PRIVATE PROCEDURE
-- Not visible outside the package
------------------------------------------------------------

PROCEDURE validate_email
(
    p_email IN VARCHAR2
)

IS

BEGIN


    IF p_email NOT LIKE '%@%' THEN

        RAISE_APPLICATION_ERROR(
            -20001,
            'Invalid email format'
        );

    END IF;



EXCEPTION


    WHEN OTHERS THEN

        RAISE;


END validate_email;



------------------------------------------------------------
-- PRIVATE PROCEDURE
------------------------------------------------------------

PROCEDURE validate_status
(
    p_status IN VARCHAR2
)

IS

BEGIN


    IF p_status NOT IN
    (
        'PENDING',
        'SHORTLISTED',
        'ACCEPTED',
        'REJECTED'
    )

    THEN

        RAISE_APPLICATION_ERROR(
            -20002,
            'Invalid application status'
        );

    END IF;



EXCEPTION

    WHEN OTHERS THEN

        RAISE;


END validate_status;



------------------------------------------------------------
-- PUBLIC PROCEDURE
------------------------------------------------------------

PROCEDURE register_candidate
(
    p_candidate_id IN CANDIDATE.CANDIDATE_ID%TYPE,
    p_full_name    IN CANDIDATE.FULL_NAME%TYPE,
    p_email        IN CANDIDATE.EMAIL%TYPE,
    p_message      OUT VARCHAR2
)

IS

BEGIN


    validate_email(p_email);



    INSERT INTO CANDIDATE
    VALUES
    (
        p_candidate_id,
        p_full_name,
        p_email,
        SYSDATE
    );


    COMMIT;


    p_message :=
    'Candidate registered successfully';



EXCEPTION


    WHEN DUP_VAL_ON_INDEX THEN

        ROLLBACK;

        p_message :=
        'Candidate already exists';



    WHEN OTHERS THEN

        ROLLBACK;

        p_message :=
        SQLERRM;



END register_candidate;



------------------------------------------------------------
-- FUNCTION
------------------------------------------------------------

FUNCTION count_job_applications
(
    p_job_id IN APPLICATION.JOB_OPENING_ID%TYPE
)

RETURN NUMBER

IS

    v_count NUMBER;


BEGIN


    SELECT COUNT(*)

    INTO v_count

    FROM APPLICATION

    WHERE JOB_OPENING_ID = p_job_id;



    RETURN v_count;



EXCEPTION


    WHEN OTHERS THEN

        RETURN -1;



END count_job_applications;



------------------------------------------------------------
-- FUNCTION
------------------------------------------------------------

FUNCTION check_job_status
(
    p_job_id IN JOB_OPENING.JOB_OPENING_ID%TYPE
)

RETURN VARCHAR2

IS

    v_status VARCHAR2(50);


BEGIN


    SELECT STATUS

    INTO v_status

    FROM JOB_OPENING

    WHERE JOB_OPENING_ID = p_job_id;



    RETURN v_status;



EXCEPTION


    WHEN NO_DATA_FOUND THEN

        RETURN 'JOB NOT FOUND';



    WHEN OTHERS THEN

        RETURN 'ERROR';



END check_job_status;



END pkg_recruitment_management;
/
