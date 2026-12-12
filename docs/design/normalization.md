# Normalization – Online Job Recruitment System (UNF → 3NF)


Student Name: BILL FRAZER ELIA
Student ID: 20252SEN030 
Group: C 
Project: BILL_20252SEN030_Online_JobRecruitmentSystem |
Database:Oracle 26ai Free · PDB `C_20252SEN030_BILL_JOB_DB` · user `BILL_ADMIN` |

This document shows how the recruiting data was designed step by step, from one wide, repeating record (UNF) to the six tables in Third Normal Form (3NF) that exist in the Oracle database.

---

## 1. Unnormalized form (UNF)

If all recruiting facts were kept in one big record per application, it would look like this. Curly braces `{ }` mark a **repeating group**.

```
RECRUITING (
    application_id,
    candidate_name, candidate_email, candidate_registered_at,
    job_title, job_created_at, job_status,
    department_name,
    applied_at, application_status, candidate_rating,
    { interviewer, score, interviewed_at },      -- an application has several interviews
    offer_status, offered_at, salary             -- present only if an offer was made
)
```

**Problems of the UNF design (anomalies)**

| Anomaly | Example in this system |
|---|---|
| **Update anomaly** | A candidate who applies to 5 jobs has their name and email stored 5 times. Changing the email means changing 5 rows, and missing one creates conflicting data. |
| **Insert anomaly** | A new department or a new job opening cannot be saved until someone applies to it. A new candidate cannot register without applying. |
| **Delete anomaly** | Deleting the only application for a job also deletes all knowledge that the job opening and its department exist. |
| **Repeating group** | The interviews of one application sit in one record, so the number of interviews is fixed or the columns are crowded with repeated values. |
| **Many NULLs** | Most applications have no offer, so the offer columns are mostly empty. |

---

## 2. First Normal Form (1NF)

**Rule:** every column holds one atomic value, there are no repeating groups, and each row is identified by a key.

**What changed:** the repeating group of interviews was removed. Each interview now becomes its own row, so one application appears on several rows (one per interview). All values are single values (for example, name, date and score are separate columns).

```
RECRUITING_1NF (
    application_id, interview_id,            -- composite primary key (application_id, interview_id)
    candidate_name, candidate_email, candidate_registered_at,
    job_title, job_created_at, job_status, department_name,
    applied_at, application_status, candidate_rating,
    interviewer, score, interviewed_at,
    offer_status, offered_at, salary
)
```

**Remaining problem:** the application, candidate, job and offer facts are now repeated on every interview row.

---

## 3. Second Normal Form (2NF)

**Rule:** the table is in 1NF and **no non-key column depends on only part of a composite key** (no partial dependency).

**Dependencies found with key (application_id, interview_id):**

| Determinant | Determines | Type |
|---|---|---|
| `interview_id` | interviewer, score, interviewed_at (and which application it belongs to) | The interview facts describe one interview |
| `application_id` | candidate, job, applied_at, status, rating, offer data | **Partial dependency**: these columns depend on only part of the key |

**What changed:** the table was split so that each fact depends on the whole key of its own table.

```
INTERVIEW (interview_id PK, application_id FK, interviewer, score, interviewed_at)

APPLICATION_2NF (application_id PK,
    candidate_name, candidate_email, candidate_registered_at,
    job_title, job_created_at, job_status, department_name,
    applied_at, application_status, candidate_rating,
    offer_status, offered_at, salary)
```

**Remaining problem:** `APPLICATION_2NF` still repeats candidate, job and department data for every application. These are **transitive dependencies**, solved in the next step.

---

## 4. Third Normal Form (3NF)

**Rule:** the table is in 2NF and **no non-key column depends on another non-key column** (no transitive dependency). Every non-key column depends on "the key, the whole key, and nothing but the key".

**Transitive dependencies found in `APPLICATION_2NF`:**

| Chain | Meaning | Resolved by |
|---|---|---|
| `application_id` → `candidate_id` → candidate_name, candidate_email, candidate_registered_at | Candidate facts depend on the candidate, not on the application | Table **CANDIDATE** |
| `application_id` → `job_opening_id` → job_title, job_created_at, job_status, `department_id` | Job facts depend on the job opening, not on the application | Table **JOB_OPENING** |
| `job_opening_id` → `department_id` → department_name | The department name depends on the department, not on the job opening | Table **DEPARTMENT** |
| `application_id` → offer_status, offered_at, salary | One optional offer per application | Table **OFFER** (avoids NULL-filled columns for the many applications that get no offer) |

**Many-to-many relationship:** one candidate can apply to many job openings, and one job opening receives many candidates. `APPLICATION` resolves this as the **junction table**; it keeps the pair `candidate_id` + `job_opening_id` (made unique) and the facts about the application itself (date, status, rating).

---

## 5. Final result: tables in 3NF

| Table | Primary key | Foreign keys | Non-key columns (each depends only on the key) |
|---|---|---|---|
| DEPARTMENT | department_id | — | department_name |
| CANDIDATE | candidate_id | — | full_name, email, registered_at |
| JOB_OPENING | job_opening_id | department_id → DEPARTMENT | title, created_at, status |
| APPLICATION | application_id | candidate_id → CANDIDATE, job_opening_id → JOB_OPENING | applied_at, status, candidate_rating |
| INTERVIEW | interview_id | application_id → APPLICATION | interviewer, score, interviewed_at |
| OFFER | offer_id | application_id → APPLICATION | offer_status, offered_at, salary |

```
DEPARTMENT 1 ──< JOB_OPENING 1 ──< APPLICATION >── 1 CANDIDATE
                                       │
                                       ├──< INTERVIEW
                                       └──o OFFER   (at most one per application)
```

**3NF check, table by table**

| Table | Why it is in 3NF |
|---|---|
| DEPARTMENT | Only `department_name` depends on `department_id`. |
| CANDIDATE | All columns describe the candidate. `email` is also unique, so it is a second candidate key; no non-key column determines another. |
| JOB_OPENING | Title, creation date and status describe the opening. The department is stored as a key, not as text. |
| APPLICATION | Date, status and rating describe this single application; candidate and job details are stored only by key. |
| INTERVIEW | Interviewer, score and date describe one interview. |
| OFFER | Status, date and salary describe one offer; `application_id` is unique, which makes the relationship one-to-zero-or-one. |

---

## 6. How the anomalies were solved

| Anomaly | Solution in the final design |
|---|---|
| Update | A candidate's email is stored once in `CANDIDATE`; a department name once in `DEPARTMENT`. |
| Insert | Departments, job openings and candidates can be added before any application exists. |
| Delete | Deleting an application does not delete the candidate, the job opening or the department. Delete rules protect history (see `data_dictionary.md`, section 3). |
| Repeating group | Interviews have their own table, so an application can have any number of them. |
| NULL-filled columns | Offer columns live in `OFFER`, so applications without an offer have no empty offer fields. |

---

## 7. Keys and constraints chosen during normalization

- **Surrogate primary keys** (`*_id`, identity columns) are used in every table because they are short, never change and make joins fast.
- **Natural keys** are still protected with `UNIQUE`: `department_name`, `candidate.email`, the pair `(candidate_id, job_opening_id)` in `APPLICATION`, and `offer.application_id`.
- Details of every column, constraint and delete rule are in `data_dictionary.md`. The diagram is in `erd.png`.
