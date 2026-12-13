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


# Innovation Testing Report

## PL/SQL Package Automation

### Overview

The Online Job Recruitment System implements a PL/SQL package named `RECRUITMENT_PKG` to automate the application submission process. The package centralizes recruitment-related business logic within the Oracle database, improving code organization, maintainability, and data integrity.

---

## Innovation Objectives

The package was developed to:

- Automate candidate application processing.
- Reduce repetitive SQL operations.
- Enforce business rules at the database level.
- Maintain data consistency during recruitment operations.
- Prevent duplicate job applications.

---

# Test Results

## Test 1: PL/SQL Package Automation

### Objective
Verify that the package and package body were successfully created and compiled.

### Test Performed

```sql
SELECT OBJECT_NAME, OBJECT_TYPE, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'RECRUITMENT_PKG';
```

### Expected Result

- Package exists.
- Package body exists.
- Both objects have a status of **VALID**.

### Actual Result

The package and package body compiled successfully without errors and were available for execution.

**Status:** ✅ Passed

---

## Test 2: Data Insertion Procedure

### Objective

Verify that the `PROCESS_APPLICATION` procedure inserts a new application into the `APPLICATION` table.

### Test Performed

```sql
BEGIN
    recruitment_pkg.process_application(
        candidate_id,
        job_opening_id
    );
END;
/
```

A candidate-job combination that did not previously exist was selected.

### Expected Result

- A new application record is inserted.
- The application date is recorded automatically.
- The application status is initialized as **Applied**.

### Verification

```sql
SELECT APPLICATION_ID,
       CANDIDATE_ID,
       JOB_OPENING_ID,
       APPLIED_AT,
       STATUS
FROM APPLICATION
WHERE CANDIDATE_ID = ...
AND JOB_OPENING_ID = ...;
```

### Actual Result

The application was inserted successfully and stored with the correct candidate ID, job opening ID, application date, and status.

**Status:** ✅ Passed

---

## Test 3: Candidate-Job Validation

### Objective

Ensure that duplicate applications for the same candidate and job opening are prevented.

### Test Performed

The same candidate attempted to apply for the same job opening a second time.

```sql
BEGIN
    recruitment_pkg.process_application(
        candidate_id,
        job_opening_id
    );
END;
/
```

### Expected Result

The system rejects the duplicate application.

### Actual Result

Oracle prevented the duplicate record by enforcing the unique constraint on the combination of Candidate ID and Job Opening ID.

Example error:

```
ORA-00001:
unique constraint
(BILL_ADMIN.UQ_APPLICATION_CANDIDATE_JOB)
violated
```

This confirms that duplicate applications are not permitted.

**Status:** ✅ Passed

---

## Test 4: Recruitment Workflow Processing

### Objective

Verify that the package correctly executes the recruitment workflow.

### Workflow

1. Candidate submits an application.
2. Procedure validates the request.
3. A new application record is created.
4. Application date is generated automatically.
5. Initial status is assigned as **Applied**.
6. Transaction is committed.

### Verification

The inserted record was retrieved from the database to confirm that the workflow completed successfully.

### Actual Result

The recruitment workflow executed correctly, and the application was successfully stored in the database.

**Status:** ✅ Passed

---

# Innovation Achievements

The implemented PL/SQL package provides the following improvements:

- Centralized recruitment business logic.
- Automated application submission.
- Automatic transaction management.
- Database-level validation.
- Prevention of duplicate applications.
- Improved data integrity and consistency.
- Easier maintenance through modular PL/SQL programming.

---

# Conclusion

The `RECRUITMENT_PKG` package successfully demonstrates database automation within the Online Job Recruitment System. Testing confirmed that the package processes applications correctly, inserts valid records, prevents duplicate submissions, and supports a reliable recruitment workflow. The innovation improves efficiency, enforces business rules, and enhances the overall reliability of the recruitment system.

---

## Summary of Test Results

| Test | Description | Result |
|------|-------------|--------|
| 1 | PL/SQL Package Automation | ✅ Passed |
| 2 | Data Insertion Procedure | ✅ Passed |
| 3 | Candidate-Job Validation | ✅ Passed |
| 4 | Recruitment Workflow Processing | ✅ Passed |
