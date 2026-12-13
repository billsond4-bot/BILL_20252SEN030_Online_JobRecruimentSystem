/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System
File        : 04_count_candidate_applications.sql

Description :
Counts applications submitted by a candidate.
============================================================
*/


CREATE OR REPLACE FUNCTION func_count_candidate_applications
(
    p_candidate_id IN CANDIDATE.CANDIDATE_ID%TYPE
)

RETURN NUMBER

IS

    v_total NUMBER;


BEGIN


    SELECT COUNT(*)

    INTO v_total

    FROM APPLICATION

    WHERE CANDIDATE_ID = p_candidate_id;



    RETURN v_total;



EXCEPTION


    WHEN NO_DATA_FOUND THEN

        RETURN 0;



    WHEN VALUE_ERROR THEN

        RETURN -1;



    WHEN OTHERS THEN

        RETURN -1;



END func_count_candidate_applications;
/
