/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 04_previous_application_date.sql

Business Question:
When did each candidate submit their previous application?
============================================================
*/


SELECT

    CANDIDATE_ID,

    APPLICATION_ID,

    APPLIED_AT AS CURRENT_APPLICATION_DATE,


    LAG(APPLIED_AT) OVER(
        PARTITION BY CANDIDATE_ID
        ORDER BY APPLIED_AT
    ) AS PREVIOUS_APPLICATION_DATE


FROM APPLICATION


ORDER BY
    CANDIDATE_ID,
    APPLIED_AT;
