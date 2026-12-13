------------------------------------------------------------
-- PACKAGE BODY
------------------------------------------------------------

CREATE OR REPLACE PACKAGE BODY pkg_recruitment
IS


------------------------------------------------------------
-- PRIVATE PROCEDURE
-- Not visible outside the package
------------------------------------------------------------

PROCEDURE validate_email (
    p_email VARCHAR2
)
IS
BEGIN

    IF p_email NOT LIKE '%@%' THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Invalid email format'
        );
    END IF;

END validate_email;



------------------------------------------------------------
-- REGISTER CANDIDATE
------------------------------------------------------------

PROCEDURE register_candidate (

    p_candidate_id IN CANDIDATE.CANDIDATE_ID%TYPE,
    p_full_name    IN CANDIDATE.FULL_NAME%TYPE,
    p_email        IN CANDIDATE.EMAIL%TYPE

)
IS
BEGIN

    validate_email(p_email);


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


EXCEPTION

    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(
            -20002,
            'Candidate already exists'
        );

END register_candidate;



------------------------------------------------------------
-- CREATE JOB
------------------------------------------------------------

PROCEDURE create_job (

    p_job_id        IN JOB_OPENING.JOB_OPENING_ID%TYPE,
    p_title         IN JOB_OPENING.TITLE%TYPE,
    p_department_id IN JOB_OPENING.DEPARTMENT_ID%TYPE,
    p_status        IN JOB_OPENING.STATUS%TYPE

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


EXCEPTION

    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(
            -20003,
            'Job already exists'
        );


END create_job;



------------------------------------------------------------
-- APPLY JOB
------------------------------------------------------------

PROCEDURE apply_job (

    p_application_id IN APPLICATION.APPLICATION_ID%TYPE,
    p_candidate_id   IN APPLICATION.CANDIDATE_ID%TYPE,
    p_job_id         IN APPLICATION.JOB_OPENING_ID%TYPE

)
IS
BEGIN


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


EXCEPTION

    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(
            -20004,
            'Application already exists'
        );


END apply_job;



------------------------------------------------------------
-- FUNCTION COUNT APPLICATIONS
------------------------------------------------------------

FUNCTION count_applications (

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
        RETURN 0;


END count_applications;



END pkg_recruitment;
/
