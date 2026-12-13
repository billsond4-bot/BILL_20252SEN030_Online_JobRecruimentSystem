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

    c.CANDIDATE_ID,

    c.FULL_NAME,

    COUNT(a.APPLICATION_ID)
    AS APPLICATIONS_SENT


FROM CANDIDATE c


LEFT JOIN APPLICATION a

ON c.CANDIDATE_ID =
   a.CANDIDATE_ID


GROUP BY

    c.CANDIDATE_ID,

    c.FULL_NAME


ORDER BY APPLICATIONS_SENT DESC;
