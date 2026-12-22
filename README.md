# Student Management Database - Robot Framework Integration Tests

## Project Description

This project demonstrates PostgreSQL database integration testing with Python and Robot Framework. It uses the real local `student_db` database and verifies CRUD operations, constraints, transactions, performance measurements, and safe parameterized SQL behavior.

This project is suitable for a "Test et Validation" course demonstration. It does not use SQLite, Selenium, mocks, or a replacement test framework.

## Objectives

- Verify PostgreSQL connection and disconnection.
- Test create, read, update, and delete operations.
- Verify primary key, unique email, NOT NULL, and age CHECK constraints.
- Demonstrate transaction COMMIT and ROLLBACK behavior.
- Measure basic local operation timings.
- Demonstrate parameterized SQL and existing-record integrity.
- Keep test data isolated and repeatable.

## Technology

| Technology | Purpose |
|---|---|
| Python 3.11 | Runtime for Robot Framework and the PostgreSQL driver |
| PostgreSQL 18 | Real relational database used in all tests |
| psycopg2-binary | PostgreSQL database driver |
| Robot Framework | Test automation framework |
| DatabaseLibrary | PostgreSQL keywords used by Robot Framework |
| RIDE | Optional graphical editor for Robot Framework |
| VS Code | Development and execution environment |

## Folder Structure

```text
Projet4/
├── SQL/
│   ├── create_database.sql
│   ├── create_tables.sql
│   └── sample_data.sql
├── Resources/
│   ├── database_keywords.robot
│   └── common_variables.robot
├── Tests/
│   ├── connection.robot
│   ├── create.robot
│   ├── read.robot
│   ├── update.robot
│   ├── delete.robot
│   ├── constraints.robot
│   ├── transactions.robot
│   ├── performance.robot
│   └── security.robot
├── Results/
├── setup_database.ps1
├── run_tests.ps1
├── requirements.txt
├── .env.example
└── README.md
```

## Database Schema

```sql
CREATE TABLE students (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    age INTEGER CHECK (age >= 18)
);
```

The identity column generates an integer primary key. PostgreSQL enforces email uniqueness and the minimum age. The application tests do not replace these constraints with Python-only validation.

## Installation on Windows

Open PowerShell in the project directory.

```powershell
Set-Location C:\Users\Ghada\Desktop\Projet4
py -3 -m venv venv
.\venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

If PowerShell blocks activation:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\venv\Scripts\Activate.ps1
```

## PostgreSQL and Local Credentials

PostgreSQL must be running on `localhost:5432`.

1. Copy `.env.example` to `.env`.
2. Replace `DB_PASSWORD` with the local `postgres` password.
3. Never commit `.env`.

Example `.env` format:

```text
DB_HOST=localhost
DB_PORT=5432
DB_NAME=student_db
DB_USER=postgres
DB_PASSWORD=replace_with_local_password
```

Initialize the database:

```powershell
.\setup_database.ps1
```

The setup script:

- connects to the `postgres` maintenance database;
- creates `student_db` if it does not already exist;
- creates the `students` table;
- inserts sample records with email conflict protection.

It does not delete unrelated databases or tables.

## Run the Tests

All tests:

```powershell
.\run_tests.ps1
```

The same command with Robot directly:

```powershell
.\venv\Scripts\Activate.ps1
robot --outputdir Results Tests/
```

Specific suite:

```powershell
.\run_tests.ps1 -Suite 'Tests\create.robot'
```

Specific test case:

```powershell
.\run_tests.ps1 -Suite 'Tests\create.robot' -Test 'Insert Valid Student And Verify It'
```

Detailed log:

```powershell
robot --loglevel DEBUG --outputdir Results Tests/
```

## Test Suites

- `connection.robot`: verifies `SELECT 1` and PostgreSQL connectivity.
- `create.robot`: verifies valid insertion and rejected duplicate, missing-name, and invalid-age operations.
- `read.robot`: verifies retrieval by ID/email and nonexistent records.
- `update.robot`: verifies name and email updates.
- `delete.robot`: verifies existing and nonexistent deletion behavior.
- `constraints.robot`: exercises PostgreSQL uniqueness, NOT NULL, and CHECK constraints.
- `transactions.robot`: demonstrates explicit COMMIT and ROLLBACK.
- `performance.robot`: logs elapsed time for SELECT, INSERT, and UPDATE operations.
- `security.robot`: demonstrates parameterized SQL with SQL-injection-like text and verifies table integrity.

## Reports

After execution:

- `Results/report.html`: summary, pass/fail counts, and suite totals.
- `Results/log.html`: detailed keyword execution and messages.
- `Results/output.xml`: machine-readable execution result.

Open them in a browser or through VS Code. Timing values are observations from the local machine and are not acceptance thresholds.

## RIDE

Install RIDE with the project requirements, then launch it from the virtual environment:

```powershell
.\venv\Scripts\python.exe -m ride
```

In RIDE:

1. Open Project and select `C:\Users\Ghada\Desktop\Projet4`.
2. Open files from `Tests/` and `Resources/`.
3. Select **Settings** to review resources and suite setup/teardown.
4. Select **Variables** to review shared configuration.
5. Select **Test Cases** to run individual cases.
6. Select **Keywords** to inspect reusable database keywords.
7. Run a suite or test case from RIDE and open the generated report/log.

Environment variables must be set before starting RIDE. Start RIDE from a PowerShell session after importing `.env` with `.\run_tests.ps1` or use `.env` values in your terminal environment.

## Security and Least Privilege

The test suite uses `DB_PASSWORD` locally and never prints it. SQL values are passed as bound parameters to prevent content from being interpreted as SQL.

A production-style restricted PostgreSQL user should receive only required privileges, for example CRUD on `students` and no `DROP`, `ALTER`, or administration privileges. This project does not claim full security from these tests alone. `DROP`, `ALTER`, and destructive payloads are intentionally avoided.

## Known Limitations

- Tests require local PostgreSQL credentials.
- Performance timings vary by machine and database environment.
- RIDE compatibility depends on a supported wxPython build.
- The suite uses the `postgres` user for local demonstration; least-privilege testing can be added as a separate restricted user exercise.

