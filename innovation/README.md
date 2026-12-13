# Innovation Feature
## Online Job Recruitment System

### Student Information
Name: Bill Frazer Elia  
Student ID: 20252SEN030  
Group: C  

---

## Innovation Title

AI-Based Candidate Ranking and Job Recommendation Support

---

## Description

The innovation added to the Online Job Recruitment System is a
candidate ranking feature that helps recruiters identify the most
suitable candidates based on application activity and recruitment
information.

Instead of manually checking all applications, the system can rank
candidates according to measurable factors such as:

- Number of submitted applications
- Previous recruitment activity
- Application status
- Job matching information

---

## Problem Solved

Recruiters may receive many applications for one job opening.
Reviewing every candidate manually requires more time and effort.

The ranking feature improves decision making by displaying candidates
according to their recruitment activity.

---


## Innovation: Automated Application Processing Using PL/SQL Package

The Online Job Recruitment System introduces an automated application processing feature using an Oracle PL/SQL package called `RECRUITMENT_PKG`.

The package contains a procedure named `PROCESS_APPLICATION` which simplifies the process of submitting job applications. Instead of manually inserting application records into the database, the system automatically creates a new application record by receiving the candidate ID and job opening ID as input parameters.

### How the Innovation Works

When a candidate applies for a job, the procedure performs the following tasks:

1. Receives the candidate ID and job opening ID as input parameters.
2. Generates a unique application ID using an Oracle sequence.
3. Inserts the application details into the APPLICATION table.
4. Automatically records the application date using the system date.
5. Assigns the initial application status.
6. Handles database errors using exception handling.

### Database Validation and Error Prevention

The innovation also improves data quality by using database constraints. For example, the system prevents a candidate from applying for the same job opening more than once through the `UQ_APPLICATION_CANDIDATE_JOB` unique constraint.

If a duplicate application is detected, the PL/SQL exception handling captures the error and prevents invalid data from being stored.

### Evidence of Implementation

The innovation was tested successfully through Oracle SQL Developer/SQL*Plus:

- The `RECRUITMENT_PKG` package was created and validated.
- The `PROCESS_APPLICATION` procedure successfully inserted new application records.
- The system prevented duplicate applications automatically.
- Exception handling displayed meaningful error messages when invalid operations occurred.

### Benefits of the Innovation

This innovation provides:

- Faster and automated recruitment operations.
- Reduced manual database entry errors.
- Improved data integrity through validation rules.
- Better maintainability by grouping recruitment logic inside a PL/SQL package.
- A foundation for extending the system with additional recruitment workflows.

### Screenshots

The following screenshots provide evidence of the implemented innovation:

1. Package creation and validation.
2. Successful execution of `PROCESS_APPLICATION`.
3. Newly inserted application record.
4. Duplicate application prevention through database constraints.

- RANK()
- DENSE_RANK()
- Aggregate functions

These functions analyze recruitment data and generate candidate
ranking results.

---

## Source Files

The implementation is available in:
