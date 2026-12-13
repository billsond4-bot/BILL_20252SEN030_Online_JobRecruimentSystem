/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 06_process_pending_applications.sql

Description :
Uses an explicit cursor and BULK COLLECT to process multiple
pending applications efficiently.

Business Question:
Which process in the system must handle many rows, and when
would processing them in bulk be faster than one at a time?

============================================================
*/


CREATE OR REPLACE PROCEDURE proc_process_pending_applications

IS


    --------------------------------------------------------
    -- Explicit Cursor
    --------------------------------------------------------

    CURSOR cur_pending_applications IS

        SELECT
            APPLICATION_ID,
            CANDIDATE_ID,
            JOB_OPENING_ID,
            STATUS

        FROM APPLICATION

        WHERE STATUS = 'PENDING';



    --------------------------------------------------------
    -- Collection Type for BULK COLLECT
    --------------------------------------------------------

    TYPE application_table IS TABLE OF
    cur_pending_applications%ROWTYPE;



    v_applications application_table;



BEGIN


    OPEN cur_pending_applications;



    FETCH cur_pending_applications

    BULK COLLECT INTO v_applications;



    CLOSE cur_pending_applications;



    --------------------------------------------------------
    -- Process Multiple Rows
    --------------------------------------------------------

    FOR i IN 1 .. v_applications.COUNT

    LOOP


        DBMS_OUTPUT.PUT_LINE(

            'Application ID: '
            || v_applications(i).APPLICATION_ID
            ||
            ' Candidate ID: '
            || v_applications(i).CANDIDATE_ID
            ||
            ' Status: '
            || v_applications(i).STATUS

        );


    END LOOP;



    COMMIT;



EXCEPTION


    WHEN NO_DATA_FOUND THEN


        ROLLBACK;


        DBMS_OUTPUT.PUT_LINE(
            'No pending applications found.'
        );



    WHEN COLLECTION_IS_NULL THEN


        ROLLBACK;


        DBMS_OUTPUT.PUT_LINE(
            'Application collection is empty.'
        );



    WHEN OTHERS THEN


        ROLLBACK;


        DBMS_OUTPUT.PUT_LINE(
            'Processing failed: '
            || SQLERRM
        );



END proc_process_pending_applications;
/
