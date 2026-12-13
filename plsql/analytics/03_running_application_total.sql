/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 03_running_application_total.sql

Description :
Calculates cumulative applications over time.

Business Question:
How does the number of applications grow over time?

============================================================
*/


SELECT


    TRUNC(APPLIED_AT)
    AS APPLICATION_DATE,


    COUNT(APPLICATION_ID)
    AS DAILY_APPLICATIONS,


    SUM(COUNT(APPLICATION_ID))
    OVER
    (
        ORDER BY TRUNC(APPLIED_AT)
    )
    AS RUNNING_TOTAL_APPLICATIONS



FROM APPLICATION



GROUP BY

    TRUNC(APPLIED_AT)



ORDER BY

    APPLICATION_DATE;
