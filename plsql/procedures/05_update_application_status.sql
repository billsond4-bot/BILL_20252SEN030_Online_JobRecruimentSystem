/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 05_create_offer.sql
Description : Creates a job offer for a successful applicant.
============================================================
*/

CREATE OR REPLACE PROCEDURE proc_create_offer (
    p_offer_id         IN OFFER.OFFER_ID%TYPE,
    p_application_id   IN OFFER.APPLICATION_ID%TYPE,
    p_offer_status     IN OFFER.OFFER_STATUS%TYPE,
    p_salary           IN OFFER.SALARY%TYPE
)
IS
BEGIN

    INSERT INTO OFFER
    (
        offer_id,
        application_id,
        offer_status,
        offered_at,
        salary
    )
    VALUES
    (
        p_offer_id,
        p_application_id,
        p_offer_status,
        SYSDATE,
        p_salary
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Job offer created successfully.');

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Offer ID already exists.');

    WHEN VALUE_ERROR THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Invalid value entered.');

    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);

END proc_create_offer;
/
