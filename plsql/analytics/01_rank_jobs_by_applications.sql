/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 01_rank_jobs_by_applications.sql

Description :
Ranks job openings according to the number of applications.

Business Question:
Which job openings receive the highest number of applications?

============================================================
*/


SELECT

    j.JOB_OPENING_ID,

    j.TITLE,

    COUNT(a.APPLICATION_ID)
    AS TOTAL_APPLICATIONS,


    RANK() OVER
    (
        ORDER BY COUNT(a.APPLICATION_ID) DESC
    )
    AS JOB_RANK


FROM JOB_OPENING j


LEFT JOIN APPLICATION a

ON j.JOB_OPENING_ID =
   a.JOB_OPENING_ID


GROUP BY

    j.JOB_OPENING_ID,

    j.TITLE


ORDER BY JOB_RANK;
