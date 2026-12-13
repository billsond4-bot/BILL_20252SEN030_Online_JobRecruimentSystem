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

    STATUS,

    COUNT(*) AS TOTAL_APPLICATIONS


FROM APPLICATION


GROUP BY STATUS;

