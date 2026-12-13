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

    a.APPLICATION_ID,

    c.FULL_NAME AS CANDIDATE_NAME,

    j.TITLE AS JOB_TITLE,

    a.STATUS,

    a.APPLIED_AT


FROM APPLICATION a


JOIN CANDIDATE c

ON a.CANDIDATE_ID =
   c.CANDIDATE_ID



JOIN JOB_OPENING j

ON a.JOB_OPENING_ID =
   j.JOB_OPENING_ID



ORDER BY a.APPLIED_AT DESC;
