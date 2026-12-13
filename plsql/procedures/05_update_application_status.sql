/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 05_update_application_status.sql
Description : Update application status
============================================================
*/


CREATE OR REPLACE PROCEDURE proc_update_application_status
(
    p_application_id IN APPLICATION.APPLICATION_ID%TYPE,
    p_new_status IN APPLICATION.STATUS%TYPE,
    p_old_status OUT APPLICATION.STATUS%TYPE,
    p_message OUT VARCHAR2
)

IS

BEGIN


    SELECT STATUS
    INTO p_old_status
    FROM APPLICATION
    WHERE APPLICATION_ID = p_application_id;



    UPDATE APPLICATION

    SET STATUS = p_new_status

    WHERE APPLICATION_ID = p_application_id;



    COMMIT;


    p_message := 'Application status updated successfully';



EXCEPTION


    WHEN NO_DATA_FOUND THEN

        ROLLBACK;

        p_message := 'Application not found';



    WHEN VALUE_ERROR THEN

        ROLLBACK;

        p_message := 'Invalid status value';



    WHEN OTHERS THEN

        ROLLBACK;

        p_message := 'Update failed: '||SQLERRM;



END proc_update_application_status;
/
