/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 01_set_application_date.sql

Description :
Automatically sets application date before inserting
a new job application.

============================================================
*/


CREATE OR REPLACE TRIGGER trg_set_application_date

BEFORE INSERT ON APPLICATION

FOR EACH ROW


BEGIN


    IF :NEW.APPLIED_AT IS NULL THEN

        :NEW.APPLIED_AT := SYSDATE;

    END IF;


EXCEPTION


    WHEN OTHERS THEN

        RAISE_APPLICATION_ERROR
        (
            -20010,
            'Unable to set application date'
        );


END;
/
