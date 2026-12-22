# Video Demonstration Script: Student Management Database

## Target Length

Approximately 5-7 minutes. Record with OBS Studio while displaying VS Code, pgAdmin or psql, RIDE, and the browser report.

## 0:00-0:45 - Introduction

**Say:** "This project demonstrates database integration testing for a Student Management Database. The objective is to test PostgreSQL operations through Robot Framework, not to mock the database."

**Show:**
- VS Code project folder.
- PostgreSQL, pgAdmin or psql, and the terminal.

**Say:** "PostgreSQL stores the real data, psycopg2 connects Python to PostgreSQL, DatabaseLibrary provides Robot Framework keywords, and Robot Framework executes and reports the tests."

## 0:45-1:20 - Database Demonstration

**Show:** pgAdmin connected to `student_db`, or execute:

```powershell
& 'C:\Program Files\PostgreSQL\18\bin\psql.exe' -h localhost -p 5432 -U postgres -d student_db
```

**Execute:**

```sql
\dt
\d students
SELECT * FROM students;
```

**Say:** "The table has an identity primary key, a NOT NULL name, a unique NOT NULL email, and a CHECK constraint requiring age greater than or equal to 18."

## 1:20-1:55 - Project Architecture

**Show:** the `SQL`, `Resources`, `Tests`, and `Results` folders.

**Say:** "SQL scripts initialize the database. The Resources folder contains shared variables and reusable keywords. Each test suite focuses on one responsibility."

**Point out:** [Resources/database_keywords.robot](Resources/database_keywords.robot) and [Tests/create.robot](Tests/create.robot).

## 1:55-2:25 - RIDE and Robot Syntax

**Open RIDE:**

```powershell
.\venv\Scripts\python.exe -m ride
```

**Open:** `Tests/create.robot`.

**Say:** "Robot Framework is organized into Settings, Variables, Test Cases, and Keywords. Suite Setup and Teardown avoid duplicated connection code."

**Open:** `Resources/database_keywords.robot`.

**Point out:** parameterized insert, retrieve, update, delete, and verification keywords.

## 2:25-3:20 - Live CRUD Execution

**Execute:**

```powershell
.\run_tests.ps1 -Suite 'Tests\create.robot'
.\run_tests.ps1 -Suite 'Tests\read.robot'
.\run_tests.ps1 -Suite 'Tests\update.robot'
.\run_tests.ps1 -Suite 'Tests\delete.robot'
```

**Say:** "Each test uses unique test emails and cleans its own records. The suite verifies database results, not only the absence of exceptions."

**Show:** pgAdmin or psql `SELECT * FROM students;` after one suite, and explain that test cleanup removes temporary records.

## 3:20-4:10 - Constraints and Transactions

**Execute:**

```powershell
.\run_tests.ps1 -Suite 'Tests\constraints.robot'
.\run_tests.ps1 -Suite 'Tests\transactions.robot'
```

**Say:** "Constraints run inside PostgreSQL, so duplicate email, missing name, and age below 18 are rejected before invalid data reaches the table."

**Say:** "The transaction suite starts a transaction, inserts a record, and explicitly commits one case. The rollback case inserts a record and rolls it back, then verifies it no longer exists."

## 4:10-4:40 - Security and Parameterized SQL

**Execute:**

```powershell
.\run_tests.ps1 -Suite 'Tests\security.robot'
```

**Say:** "The security test supplies SQL-injection-like text as a bound parameter. It is stored as ordinary data, not interpreted as SQL."

**Say:** "In production, a restricted database user should receive only required privileges. These educational tests do not prove a complete security review."

## 4:40-5:10 - Performance

**Execute:**

```powershell
.\run_tests.ps1 -Suite 'Tests\performance.robot'
```

**Say:** "This suite measures local elapsed time using `time.perf_counter`. The values are informational; thresholds would depend on local hardware and database environment."

## 5:10-6:00 - Full Suite and Reports

**Execute:**

```powershell
.\run_tests.ps1
```

**Open:**

- `Results/report.html`
- `Results/log.html`

**Say:** "Point out the 22-test pass result, suite totals, and the detailed keyword log."

**Show:** final database state:

```sql
SELECT * FROM students;
```

**Say:** "The sample records remain, while temporary test records have been cleaned."

## 6:00-6:30 - Conclusion

**Say:** "This project verifies real PostgreSQL behavior through reusable Robot Framework keywords. It covers CRUD, constraints, transactions, basic performance, parameterized SQL, repeatability, and reporting."

**Final reminder:** Do not show `.env` or the PostgreSQL password. Stop OBS after the final database state.
