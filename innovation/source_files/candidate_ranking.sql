
---

## Benefits

- Reduces recruiter workload
- Improves candidate selection process
- Provides data-driven recruitment decisions
- Helps identify active candidates quickly

---

## Evidence

Screenshots showing the innovation output are stored in:
innovation/source_files/candidate_ranking.sql

/*
============================================================
Innovation Feature

Candidate Ranking System
Online Job Recruitment System

============================================================
*/


SELECT

    c.CANDIDATE_ID,

    c.FULL_NAME,

    COUNT(a.APPLICATION_ID)
    AS TOTAL_APPLICATIONS,


    DENSE_RANK() OVER

    (
        ORDER BY COUNT(a.APPLICATION_ID) DESC
    )

    AS CANDIDATE_RANK


FROM CANDIDATE c


LEFT JOIN APPLICATION a

ON c.CANDIDATE_ID =
   a.CANDIDATE_ID


GROUP BY

    c.CANDIDATE_ID,

    c.FULL_NAME


ORDER BY

    CANDIDATE_RANK;
