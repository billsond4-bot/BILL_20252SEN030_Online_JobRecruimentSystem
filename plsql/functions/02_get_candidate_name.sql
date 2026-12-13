/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 02_get_candidate_name.sql

Description :
Returns candidate full name using candidate ID.
============================================================
*/


CREATE OR REPLACE FUNCTION func_get_candidate_name
(
    p_candidate_id IN CANDIDATE.CANDIDATE_ID%TYPE
)

RETURN VARCHAR2

IS

    v_name CANDIDATE.FULL_NAME%TYPE;


BEGIN


    SELECT FULL_NAME

    INTO v_name

    FROM CANDIDATE

    WHERE CANDIDATE_ID = p_candidate_id;



    RETURN v_name;



EXCEPTION


    WHEN NO_DATA_FOUND THEN

        RETURN 'Candidate Not Found';



    WHEN VALUE_ERROR THEN

        RETURN 'Invalid Candidate ID';



    WHEN OTHERS THEN

        RETURN 'Error retrieving candidate';



END func_get_candidate_name;
/
