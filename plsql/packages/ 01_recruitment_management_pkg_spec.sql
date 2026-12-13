/*
============================================================
Name        : Bill Frazer Elia
Student ID  : 20252SEN030
Group       : C
Project     : Online Job Recruitment System

File        : 01_recruitment_management_pkg_spec.sql

Description :
Package specification for managing recruitment operations.
Contains public procedures and functions accessible by users.

============================================================
*/

CREATE OR REPLACE PACKAGE pkg_recruitment_management
IS

    PROCEDURE register_candidate;

    PROCEDURE create_job_opening;

    PROCEDURE apply_for_job;

    PROCEDURE update_application_status;


    FUNCTION count_job_applications
    RETURN NUMBER;

    FUNCTION check_job_status
    RETURN VARCHAR2;

END pkg_recruitment_management;
/
