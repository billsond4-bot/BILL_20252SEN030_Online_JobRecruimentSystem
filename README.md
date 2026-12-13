Title
# Online Job Recruitment System

## Student Information

Student Name: BILL FRAZER ELIA

Student ID: 20252SEN030

Group: C

Course: INSY 8311 – Database Development with PL/SQL

Academic Year: 2026–2027

Database: Oracle Database 26ai Free

PDB Name: C_20252SEN030_BILL_JOB_DB

Database Administrator: BILL_ADMIN

Project Repository: BILL_20252SEN030_Online_JobRecruimentSystem.

## Project Overview

The Online Job Recruitment System is a database-driven application designed to simplify and improve the recruitment process. The system enables employers to publish job vacancies, applicants to submit applications, and administrators to manage recruitment records efficiently.

## Project Overview

The Online Job Recruitment System is a database-driven application designed to simplify and improve the recruitment process. The system enables employers to publish job vacancies, applicants to submit applications, and administrators to manage recruitment records efficiently.

The project demonstrates the use of Oracle Database 26ai together with PL/SQL programming techniques such as procedures, functions, packages, triggers, cursors, auditing, and database security. The system also integrates an external innovation tool that interacts directly with the Oracle database to provide users with a modern and interactive experience.



## Problem Statement

Many organizations still manage recruitment manually using paper documents, spreadsheets, or email. These methods often lead to lost applications, duplicate records, delayed communication, and difficulty tracking applicants throughout the recruitment process.

There is a need for a secure and centralized recruitment system that automates job posting, application management, applicant tracking, and reporting while enforcing business rules and maintaining data integrity.

## Main Objective

To develop a secure Oracle Database-based Online Job Recruitment System that automates recruitment processes using PL/SQL while ensuring data integrity, security, and efficient management of recruitment information.
---
## Specific Objectives

- Design a normalized recruitment database.
- Store employer, applicant, job, and application information.
- Implement business logic using PL/SQL procedures and functions.
- Enforce business rules using database triggers.
- Record database activities using an audit log.
- Secure the database using Oracle privileges and roles.
- Provide an interactive interface connected to the Oracle database.
- Generate useful reports for recruitment management.

# Data Source

A real-world recruitment dataset will be obtained from a public source such as Kaggle. The selected dataset will contain job vacancies, applicants, skills, and recruitment information suitable for educational purposes.

---

# Planned Database Tables

- Users
- Employers
- Applicants
- Jobs
- Applications
- Interviews
- Skills
- Applicant_Skills
- Departments
- Notifications
- Audit_Log

---

# Planned PL/SQL Features

## Procedures

- Add New Job
- Register Applicant
- Submit Application
- Schedule Interview
- Update Application Status

## Functions

- Count Applicants per Job
- Check Job Availability
- Calculate Total Applications

## Triggers

- Prevent applications after the deadline.
- Automatically update job status when vacancies are filled.
- Record all application status changes in the audit log.

## Cursors

- Display applicants for a selected job.
- Generate recruitment reports.

## Packages

A PL/SQL package will group recruitment-related procedures and functions for easier maintenance and reuse.

## Exception Handling

The system will handle:

- Duplicate applications
- Invalid Job IDs
- Missing applicant information
- Database errors

---

# Innovation

The innovation focuses on developing a Smart Online Job Recruitment and Candidate Management System using Oracle APEX to improve and simplify the traditional recruitment process through a centralized digital platform.

The system provides a structured environment where employers can create and manage job opportunities, review candidate applications, and monitor recruitment activities, while candidates can search for available positions, submit applications, and manage their recruitment information.

#  12: References

1. National Institute of Statistics of Rwanda (NISR). (2025). *Labour Force Survey Annual Report 2025*. https://www.statistics.gov.rw/

2. Rwanda Labour Market Information System (LMIS). (2026). *Rwanda Labour Market Information System*. https://lmis.ippis.rw/

3. Oracle. (2026). *Oracle AI Database PL/SQL Language Reference (26ai).* https://docs.oracle.com/en/database/oracle/oracle-database/26/lnpls/

4. LinkedIn Job Postings Dataset. (2024). *Kaggle*. https://www.kaggle.com/datasets/arshkon/linkedin-job-postings

5. Elmasri, R., & Navathe, S. B. (2016). *Fundamentals of Database Systems* (7th ed.). Pearson.

6. Silberschatz, A., Korth, H. F., & Sudarshan, S. (2019). *Database System Concepts* (7th ed.). McGraw-Hill Education.


# Phase I – Business Process Modeling

## Selected Business Process

Job Application Process

The Job Application Process begins when an applicant searches for a job and submits an application. The system validates and stores the application, notifies the employer, and supports the employer in reviewing applications, scheduling interviews, and updating the application status.

## Modeling Tool

draw.io (diagrams.net) using BPMN with swimlanes.

## Business Process Diagram

Link: https://app.diagrams.net/#G1Q7e8TjtKRuMl-rSArh28SeADiPXWz8kS#%7B%22pageId%22%3A%22uSyauiRXrKerwDkEPsOc%22%7D

## Supporting Explanation Document

docs/business_process/business_process_explanation.pdf

