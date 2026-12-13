/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 05_get_department_name.sql
Description : Returns the department name.
============================================================
*/

CREATE OR REPLACE FUNCTION func_get_department_name (
    p_department_id IN DEPARTMENT.DEPARTMENT_ID%TYPE
)
RETURN VARCHAR2
IS
    v_department_name DEPARTMENT.DEPARTMENT_NAME%TYPE;
BEGIN

    SELECT department_name
    INTO v_department_name
    FROM DEPARTMENT
    WHERE department_id = p_department_id;

    RETURN v_department_name;

EXCEPTION

    WHEN NO_DATA_FOUND THEN
        RETURN 'Department Not Found';

    WHEN OTHERS THEN
        RETURN SQLERRM;

END func_get_department_name;
/
