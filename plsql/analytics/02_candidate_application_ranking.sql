/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 02_rank_candidates_by_applications.sql

Description :
Ranks candidates according to application activity.

Business Question:
Which candidates submit the highest number of applications?

============================================================
*/


SELECT

    c.CANDIDATE_ID,

    c.FULL_NAME,

    COUNT(a.APPLICATION_ID)
    AS TOTAL_APPLICATIONS,


    DENSE_RANK() OVER
    (
        ORDER BY COUNT(a.APPLICATION_ID) DESC
    )
    AS CANDIDATE_RANK


FROM CANDIDATE c


LEFT JOIN APPLICATION a

ON c.CANDIDATE_ID =
   a.CANDIDATE_ID


GROUP BY

    c.CANDIDATE_ID,

    c.FULL_NAME


ORDER BY CANDIDATE_RANK;
