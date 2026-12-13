/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 06_process_pending_applications.sql

Description :
Uses an explicit cursor and BULK COLLECT to process
pending job applications.
============================================================
*/


CREATE OR REPLACE PROCEDURE proc_process_pending_applications

IS

    -- Cursor to collect pending applications
    CURSOR cur_pending_applications IS
        SELECT 
            APPLICATION_ID,
            CANDIDATE_ID,
            JOB_OPENING_ID,
            STATUS
        FROM APPLICATION
        WHERE STATUS = 'PENDING';


    -- Collection type
    TYPE application_table IS TABLE OF cur_pending_applications%ROWTYPE;


    -- Collection variable
    v_applications application_table;


BEGIN


    OPEN cur_pending_applications;


    FETCH cur_pending_applications
    BULK COLLECT INTO v_applications;


    CLOSE cur_pending_applications;



    -- Process multiple rows
    FOR i IN 1 .. v_applications.COUNT
    LOOP


        DBMS_OUTPUT.PUT_LINE(
            'Application ID: '
            || v_applications(i).APPLICATION_ID
            ||
            ' Candidate ID: '
            || v_applications(i).CANDIDATE_ID
        );


    END LOOP;



EXCEPTION


    WHEN NO_DATA_FOUND THEN

        DBMS_OUTPUT.PUT_LINE(
            'No pending applications found.'
        );


    WHEN OTHERS THEN

        DBMS_OUTPUT.PUT_LINE(
            'Error: ' || SQLERRM
        );


END proc_process_pending_applications;
/
