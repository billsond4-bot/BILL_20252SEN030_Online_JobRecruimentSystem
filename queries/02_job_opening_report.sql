/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 01_application_audit.sql

Description :
Audit query for tracking job applications.
============================================================
*/


SELECT

    j.JOB_OPENING_ID,

    j.TITLE,

    j.STATUS,

    COUNT(a.APPLICATION_ID)
    AS TOTAL_APPLICATIONS


FROM JOB_OPENING j


LEFT JOIN APPLICATION a

ON j.JOB_OPENING_ID =
   a.JOB_OPENING_ID


GROUP BY

    j.JOB_OPENING_ID,

    j.TITLE,

    j.STATUS


ORDER BY TOTAL_APPLICATIONS DESC;
