# Data Dictionary – Online Job Recruitment System

| | |
|---|---|
| **Student** | Bill Frazer Elia |
| **Student ID** | 20252SEN030 |
| **Group** | D |
| **Project** | BILL_20252SEN030_Online_JobRecruitmentSystem |
| **Course** | INSY 8311 – Database Development with PL/SQL (Final Exam, Phase IV) |
| **Database** | Oracle 26ai Free · PDB `C_20252SEN030_BILL_JOB_DB` · user `BILL_ADMIN` |
| **Tablespaces** | Tables in `RECRUITMENT_DATA` · indexes in `RECRUITMENT_INDEX` |

---

## 1. Overview of the design

The system follows one recruiting process: a **department** opens **job openings**, **candidates** register and send **applications** to openings, applications receive **interviews**, and an application can end with an **offer**.

```
DEPARTMENT 1──o< JOB_OPENING 1──o< APPLICATION >o──1 CANDIDATE
                                       1──o< INTERVIEW
                                       1──o| OFFER
```

`APPLICATION` is the junction table that resolves the many-to-many relationship between `CANDIDATE` and `JOB_OPENING` (one candidate applies to many openings; one opening receives many candidates).

Loading order (parents first): DEPARTMENT → CANDIDATE → JOB_OPENING → APPLICATION → INTERVIEW → OFFER.

---

## 2. Tables, justification and column dictionary

### 2.1 DEPARTMENT

**Purpose:** stores the company departments that own job openings (for example, Engineering or Finance).

**Normalization (3NF):** every non-key column depends only on `department_id`. Department names were taken out of `JOB_OPENING` so the same name is not repeated on every opening (this removes a transitive dependency: opening → department → department name). A department can be renamed in one place.

**Keys:** surrogate primary key `department_id` (identity). The name is a natural candidate key, so it is also `UNIQUE`, which stops duplicate departments such as "IT" and "IT".

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| department_id | NUMBER(10) | No | PK (identity) `pk_department` | Surrogate key; short, stable, and never changes even if the name changes. |
| department_name | VARCHAR2(50) | No | NOT NULL, UNIQUE `uq_department_department_name` | A department must have a name, and two departments cannot share one. 50 characters is enough for any department title. |

### 2.2 CANDIDATE

**Purpose:** stores each person who registers to apply for jobs.

**Normalization (3NF):** candidate facts (name, email, registration date) depend only on `candidate_id`. They were separated from `APPLICATION` because a candidate who applies to 5 openings would otherwise repeat the same name and email 5 times (a repeating group / partial dependency).

**Keys:** surrogate primary key `candidate_id`. `email` is `UNIQUE` because it is the natural identifier a person uses to log in and be contacted; it prevents duplicate candidate accounts.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| candidate_id | NUMBER(10) | No | PK (identity) `pk_candidate` | Surrogate key used by `APPLICATION`; independent of personal data that can change. |
| full_name | VARCHAR2(100) | No | NOT NULL | The recruiter must know who the person is; 100 characters fits long names. |
| email | VARCHAR2(150) | No | NOT NULL, UNIQUE `uq_candidate_email`, CHECK `ck_candidate_email` (`LIKE '_%@_%._%'`) | Contact address and natural unique identifier. The check rejects values that are not shaped like an email (needs `@` and a dot after it). |
| registered_at | DATE | No | NOT NULL, DEFAULT `SYSDATE` | Records when the candidate joined; defaults to the insert time so it is never forgotten. |

### 2.3 JOB_OPENING

**Purpose:** stores each vacancy the company advertises.

**Normalization (3NF):** title, creation date and status depend only on `job_opening_id`. The department is referenced by key, not copied as text.

**Keys:** surrogate primary key `job_opening_id`. The title is not unique because the same title (for example "Accountant") can be advertised more than once.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| job_opening_id | NUMBER(10) | No | PK (identity) `pk_job_opening` | Surrogate key referenced by `APPLICATION`. |
| title | VARCHAR2(100) | No | NOT NULL | An opening without a title is meaningless to applicants. |
| department_id | NUMBER(10) | **Yes** | FK → DEPARTMENT `fk_job_opening_department` | Links the opening to its department. Nullable on purpose: if a department is removed the opening can stay on record (rule `ON DELETE SET NULL`). |
| created_at | DATE | No | NOT NULL, DEFAULT `SYSDATE` | Date the opening was posted; defaults to today so reports on opening age always work. |
| status | VARCHAR2(10) | No | NOT NULL, DEFAULT `'Open'`, CHECK `ck_job_opening_status` (`'Open'`,`'Closed'`) | A new opening is open by default. The check limits the value to two legal states and prevents typing errors such as "opened". |

### 2.4 APPLICATION

**Purpose:** stores one candidate's application to one job opening, with its progress.

**Normalization (3NF):** this is the junction table for CANDIDATE and JOB_OPENING. Its non-key columns (date, status, rating) describe the *application itself*, not the candidate or the opening alone, so there is no partial dependency on either half of the pair. No transitive dependencies exist.

**Keys:** surrogate primary key `application_id` (other tables reference it with a single column). The pair `(candidate_id, job_opening_id)` is `UNIQUE` because a candidate may apply to the same opening only once.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| application_id | NUMBER(10) | No | PK (identity) `pk_application` | Surrogate key referenced by `INTERVIEW` and `OFFER`. |
| candidate_id | NUMBER(10) | No | NOT NULL, FK → CANDIDATE `fk_application_candidate`, part of UNIQUE `uq_application_candidate_job` | Every application belongs to a real candidate. |
| job_opening_id | NUMBER(10) | No | NOT NULL, FK → JOB_OPENING `fk_application_job_opening`, part of UNIQUE `uq_application_candidate_job` | Every application targets a real opening. Together with `candidate_id` it blocks duplicate applications. |
| applied_at | DATE | No | NOT NULL, DEFAULT `SYSDATE` | Submission date, needed for time-based reports; defaults to today. |
| status | VARCHAR2(15) | No | NOT NULL, DEFAULT `'Applied'`, CHECK `ck_application_status` (`'Applied'`,`'Interviewing'`,`'Offer'`,`'Rejected'`) | Tracks the pipeline stage. A new application starts as "Applied". The check keeps the status list consistent for analytics. |
| candidate_rating | NUMBER(1) | Yes | CHECK `ck_application_candidate_rating` (`BETWEEN 1 AND 5`) | Recruiter's overall rating. Optional because a new application has not been rated yet; when present it must be 1 to 5. |

### 2.5 INTERVIEW

**Purpose:** stores each interview held for an application. One application can have several interviews (for example, screening, technical and final).

**Normalization (3NF):** interviews are a repeating group of an application, so they are in their own table. Each row depends only on `interview_id`.

**Keys:** surrogate primary key `interview_id`. No unique business key exists, because the same interviewer may see the same application more than once.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| interview_id | NUMBER(10) | No | PK (identity) `pk_interview` | Surrogate key for each interview event. |
| application_id | NUMBER(10) | No | NOT NULL, FK → APPLICATION `fk_interview_application` | An interview cannot exist without the application it belongs to. |
| interviewer | VARCHAR2(100) | Yes | — | Name of the interviewer; optional because it may not be known when the interview is scheduled. |
| score | NUMBER(2) | Yes | CHECK `ck_interview_score` (`BETWEEN 1 AND 10`) | Result of the interview. Optional until the interview is marked; must be 1 to 10 when given. |
| interviewed_at | DATE | No | NOT NULL | Date of the interview; essential for scheduling and for before/after comparisons. |

### 2.6 OFFER

**Purpose:** stores the job offer made as the outcome of an application.

**Normalization (3NF):** offer data (status, date, salary) depends only on `offer_id`. It is separate from `APPLICATION` because most applications never reach the offer stage, which would leave many NULL columns in the parent table.

**Keys:** surrogate primary key `offer_id`. `application_id` is `UNIQUE`, so an application has at most one offer (a one-to-zero-or-one relationship).

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| offer_id | NUMBER(10) | No | PK (identity) `pk_offer` | Surrogate key for each offer. |
| application_id | NUMBER(10) | No | NOT NULL, FK → APPLICATION `fk_offer_application`, UNIQUE `uq_offer_application_id` | An offer must come from an application, and one application can only have one offer. |
| offer_status | VARCHAR2(10) | No | NOT NULL, DEFAULT `'Pending'`, CHECK `ck_offer_offer_status` (`'Pending'`,`'Accepted'`,`'Declined'`) | Every offer starts as "Pending" and ends as accepted or declined. |
| offered_at | DATE | Yes | CHECK `ck_offer_offered_at` (`offer_status <> 'Accepted' OR offered_at IS NOT NULL`) | Business rule: an accepted offer must have a known offer date. Other statuses may leave it empty. |
| salary | NUMBER(10,2) | Yes | CHECK `ck_offer_salary` (`salary > 0`) | Offered salary with 2 decimals. Optional while the offer is being prepared; a salary can never be zero or negative. |

---

## 3. Referential actions (Task 4)

### 3.1 Rules supported by Oracle

| Rule | Oracle support | What happens when the parent changes | When and why to apply it |
|---|---|---|---|
| ON DELETE CASCADE | Supported | When a parent row is deleted, Oracle automatically deletes all of its child rows. | Use it when the child has no meaning without the parent, such as interview lines belonging to one application. It keeps the data clean without manual cleanup, but it should not be used on data that must be kept for history. |
| ON DELETE SET NULL | Supported (FK column must be nullable) | When a parent row is deleted, the child rows stay, but their foreign key column becomes NULL. | Use it when the child is still valuable after the parent disappears, such as a job opening that remains on record after its department is removed. |
| NO ACTION / RESTRICT | NO ACTION is Oracle's default (no clause written). `RESTRICT` is not supported in Oracle; it exists in MySQL and PostgreSQL. | Oracle rejects the delete of a parent row that still has children, with error ORA-02292. | Use it to protect important history, such as applications and offers, from being deleted by accident. The user must deal with the children first. |
| ON UPDATE CASCADE | Not supported in Oracle (available in MySQL, PostgreSQL, SQL Server) | Not available: a parent key cannot be changed automatically in all child rows. | Not applicable in Oracle. See section 3.3 for how key changes are handled. |

### 3.2 Foreign-key decision table for this project

| Foreign key name | Child table | Parent table | Rule chosen | Why this rule |
|---|---|---|---|---|
| fk_job_opening_department | JOB_OPENING | DEPARTMENT | ON DELETE SET NULL | An opening and its applications are valuable history even if the department is closed; the opening just loses its department link. |
| fk_application_candidate | APPLICATION | CANDIDATE | NO ACTION | Application history must never disappear silently. A candidate with applications cannot be deleted. |
| fk_application_job_opening | APPLICATION | JOB_OPENING | NO ACTION | Applications are evidence of the hiring process, so an opening with applications cannot be deleted. Closed openings are marked `'Closed'` instead. |
| fk_interview_application | INTERVIEW | APPLICATION | ON DELETE CASCADE | An interview has no meaning without its application, so interviews are removed with it. |
| fk_offer_application | OFFER | APPLICATION | NO ACTION | An offer is a legal and financial record and must not be deleted automatically with an application. |

### 3.3 Handling key updates without ON UPDATE CASCADE

Primary keys in this database are identity (surrogate) numbers that carry no business meaning, so they never need to change. Business data that can change (a candidate's email or a department's name) is not used as a key, so changing it never touches a foreign key. If a key ever had to change, the safe approach is to insert a new parent row with the new key, update the child rows to point to it, and then delete the old parent row, all inside one transaction so everything succeeds or fails together. Using surrogate keys is the main reason ON UPDATE CASCADE is not needed.

---

## 4. Indexes (Task 5)

All indexes are stored in `RECRUITMENT_INDEX`. Primary key and unique-constraint indexes were also rebuilt into this tablespace.

| Index | Table (columns) | Type | Justification |
|---|---|---|---|
| idx_application_job_opening_id | APPLICATION (job_opening_id) | FK index | Speeds joins from openings to applications and avoids a full scan when an opening is queried or deleted. |
| idx_application_status_applied_at | APPLICATION (status, applied_at) | Composite | Supports the common report "applications of a given status in a date range" with one index. |
| idx_candidate_full_name | CANDIDATE (full_name) | Normal | Recruiters search candidates by name. |
| idx_candidate_lower_email | CANDIDATE (LOWER(email)) | Unique, function-based | Makes email lookups case-insensitive and also prevents duplicates that differ only by letter case. |
| idx_interview_application_id | INTERVIEW (application_id) | FK index | Speeds joins to applications and the CASCADE delete from `APPLICATION`. |
| idx_job_opening_department_id | JOB_OPENING (department_id) | FK index | Speeds joins to departments and the SET NULL action. |

Foreign keys `fk_application_candidate` and `fk_offer_application` are covered by the leading column of the unique indexes `uq_application_candidate_job` and `uq_offer_application_id`.

---

## 5. Views (Task 6)

| View | Type | Purpose |
|---|---|---|
| vw_application_report | Reporting (joins 4 tables) | One readable list of applications with candidate, job title, department, status, rating and interview count. |
| vw_department_summary | Summary (GROUP BY) | Per department: number of openings, number of applications and average rating. |
| vw_accepted_offers | Protected (`WITH READ ONLY`) | Shows accepted offers with candidate and job. `WITH READ ONLY` was chosen because this is a reporting view; nobody should change offers through it. |

---

## 6. Constraint inventory

All constraints are named, `ENABLED` and `VALIDATED`.

| Type | Count in the design |
|---|---|
| PRIMARY KEY | 6 (`pk_department`, `pk_candidate`, `pk_job_opening`, `pk_application`, `pk_interview`, `pk_offer`) |
| FOREIGN KEY | 5 (section 3.2) |
| UNIQUE | 4 (`uq_department_department_name`, `uq_candidate_email`, `uq_application_candidate_job`, `uq_offer_application_id`) |
| CHECK | 8 (`ck_candidate_email`, `ck_job_opening_status`, `ck_application_status`, `ck_application_candidate_rating`, `ck_interview_score`, `ck_offer_offer_status`, `ck_offer_offered_at`, `ck_offer_salary`) |
| NOT NULL | named `nn_<table>_<column>` |
| DEFAULT | `SYSDATE` on 4 date columns; `'Applied'`, `'Open'`, `'Pending'` on status columns |
