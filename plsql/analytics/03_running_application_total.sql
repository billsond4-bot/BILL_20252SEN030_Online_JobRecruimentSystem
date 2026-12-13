/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 03_running_application_total.sql

Business Question:
How do applications accumulate over time?
============================================================
*/


SELECT

    TRUNC(APPLIED_AT) AS APPLICATION_DATE,

    COUNT(APPLICATION_ID) AS DAILY_APPLICATIONS,


    SUM(COUNT(APPLICATION_ID)) OVER(
        ORDER BY TRUNC(APPLIED_AT)
    ) AS RUNNING_TOTAL_APPLICATIONS


FROM APPLICATION


GROUP BY
    TRUNC(APPLIED_AT)


ORDER BY
    APPLICATION_DATE;
