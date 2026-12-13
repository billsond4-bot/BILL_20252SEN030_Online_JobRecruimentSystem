/*
===========================================================
Name           : Bill Frazer Elia
Student ID     : 20252SEN030
Group          : C
Project        : Phase VI - Holidays and Auditing
File           : tkprof_commands.sql
===========================================================
*/


-- Find trace files location

SELECT VALUE
FROM V$DIAG_INFO
WHERE NAME = 'Diag Trace';



-- Transaction 1 TKPROF

-- Run in Command Prompt:

tkprof transaction1_trace.trc transaction1_tkprof.txt \
sort=exeela,fchela \
sys=no



-- Transaction 2 TKPROF

-- Run in Command Prompt:

tkprof transaction2_trace.trc transaction2_tkprof.txt \
sort=exeela,fchela \
sys=no



-- Verify TKPROF files created

SELECT SYS_CONTEXT('USERENV','CON_NAME') AS PDB_NAME
FROM DUAL;
/
