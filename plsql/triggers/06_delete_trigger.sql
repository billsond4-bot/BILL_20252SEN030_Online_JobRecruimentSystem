/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : 06_delete_trigger.sql
===========================================================
*/

BEGIN
    EXECUTE IMMEDIATE 'DROP TRIGGER TRG_BLOCK_DELETE';

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE <> -4080 THEN
            RAISE;
        END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_BLOCK_DELETE
BEFORE DELETE
ON EMPLOYEES
FOR EACH ROW

DECLARE

    PROCEDURE WRITE_AUDIT
    (
        P_RESULT  VARCHAR2,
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
            'DELETE',
            P_RESULT,
            P_MESSAGE
        );

        COMMIT;

    END WRITE_AUDIT;


BEGIN

    IF IS_RESTRICTED_DAY THEN

        WRITE_AUDIT
        (
            'DENIED',
            'DELETE blocked. Weekday or holiday restriction.'
        );

        RAISE_APPLICATION_ERROR
        (
            -20003,
            'DELETE is not allowed on weekdays or public holidays.'
        );

    ELSE

        WRITE_AUDIT
        (
            'ALLOWED',
            'DELETE completed successfully.'
        );

    END IF;


EXCEPTION

    WHEN OTHERS THEN
        RAISE;

END;
/

SHOW ERRORS;


SELECT
    TRIGGER_NAME,
    STATUS
FROM USER_TRIGGERS
WHERE TRIGGER_NAME='TRG_BLOCK_DELETE';


SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
