/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 05_get_department_name.sql

Description :
Returns department name using department ID.
============================================================
*/


CREATE OR REPLACE FUNCTION func_get_department_name
(
    p_department_id IN DEPARTMENT.DEPARTMENT_ID%TYPE
)

RETURN VARCHAR2

IS

    v_department_name DEPARTMENT.DEPARTMENT_NAME%TYPE;


BEGIN


    SELECT DEPARTMENT_NAME

    INTO v_department_name

    FROM DEPARTMENT

    WHERE DEPARTMENT_ID = p_department_id;



    RETURN v_department_name;



EXCEPTION


    WHEN NO_DATA_FOUND THEN

        RETURN 'Department Not Found';



    WHEN VALUE_ERROR THEN

        RETURN 'Invalid Department ID';



    WHEN OTHERS THEN

        RETURN 'Error retrieving department';



END func_get_department_name;
/
