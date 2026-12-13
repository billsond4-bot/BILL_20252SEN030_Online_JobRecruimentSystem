/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : 07_compound_trigger.sql
===========================================================
*/

BEGIN
    EXECUTE IMMEDIATE 'DROP TRIGGER TRG_EMPLOYEE_AUDIT_COMPOUND';

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE <> -4080 THEN
            RAISE;
        END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_EMPLOYEE_AUDIT_COMPOUND

FOR INSERT OR UPDATE OR DELETE
ON EMPLOYEES

COMPOUND TRIGGER


    TYPE AUDIT_RECORD IS RECORD
    (
        OPERATION VARCHAR2(20),
        RESULT    VARCHAR2(20),
        MESSAGE   VARCHAR2(400)
    );


    V_AUDIT AUDIT_RECORD;



    PROCEDURE WRITE_AUDIT
    (
        P_OPERATION VARCHAR2,
        P_RESULT VARCHAR2,
        P_MESSAGE VARCHAR2
    )

    IS

        PRAGMA AUTONOMOUS_TRANSACTION;

    BEGIN

        INSERT INTO AUDIT_LOG
        (
            USER_NAME,
            ACTION_DATE,
            ACTION_TIME,
            TABLE_NAME,
            OPERATION,
            RESULT,
            MESSAGE
        )

        VALUES
        (
            USER,
            TRUNC(SYSDATE),
            SYSTIMESTAMP,
            'EMPLOYEES',
            P_OPERATION,
            P_RESULT,
            P_MESSAGE
        );


        COMMIT;

    END WRITE_AUDIT;



BEFORE STATEMENT IS

BEGIN


    IF IS_RESTRICTED_DAY THEN


        IF INSERTING THEN

            V_AUDIT.OPERATION := 'INSERT';

        ELSIF UPDATING THEN

            V_AUDIT.OPERATION := 'UPDATE';

        ELSIF DELETING THEN

            V_AUDIT.OPERATION := 'DELETE';

        END IF;


        V_AUDIT.RESULT :=
        'DENIED';


        V_AUDIT.MESSAGE :=
        'Operation blocked because today is a restricted day.';



        WRITE_AUDIT
        (
            V_AUDIT.OPERATION,
            V_AUDIT.RESULT,
            V_AUDIT.MESSAGE
        );


        RAISE_APPLICATION_ERROR
        (
            -20004,
            'Operation denied by security rule.'
        );


    END IF;


END BEFORE STATEMENT;



AFTER STATEMENT IS

BEGIN


    IF INSERTING THEN

        WRITE_AUDIT
        (
            'INSERT',
            'ALLOWED',
            'Insert operation completed.'
        );


    ELSIF UPDATING THEN

        WRITE_AUDIT
        (
            'UPDATE',
            'ALLOWED',
            'Update operation completed.'
        );


    ELSIF DELETING THEN

        WRITE_AUDIT
        (
            'DELETE',
            'ALLOWED',
            'Delete operation completed.'
        );


    END IF;


END AFTER STATEMENT;


END;
/

SHOW ERRORS;


SELECT
    TRIGGER_NAME,
    STATUS
FROM USER_TRIGGERS
WHERE TRIGGER_NAME='TRG_EMPLOYEE_AUDIT_COMPOUND';


SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
