/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 01_enable_trace.sql

Description :
Enable Oracle SQL tracing for performance analysis.
============================================================
*/


SELECT

    j.TITLE,

    COUNT(a.APPLICATION_ID)
    AS TOTAL_APPLICATIONS


FROM JOB_OPENING j


LEFT JOIN APPLICATION a

ON j.JOB_OPENING_ID =
   a.JOB_OPENING_ID


GROUP BY

    j.TITLE


ORDER BY

    TOTAL_APPLICATIONS DESC;
