# PostgreSQL: Create init.sql File for College Database

## Objective

To learn how to create, structure, and execute an automated PostgreSQL database initialization and seeding script (`init.sql`) for a `college` database on Ubuntu Linux. This lab demonstrates schema definition with data types, constraints (PRIMARY KEY, NOT NULL, UNIQUE, CHECK, DEFAULT), automated table resets, seed data insertion, and batch execution using the PostgreSQL CLI (`psql`).

---

## Prerequisites

- Ubuntu / Debian Linux environment (WSL2 / VM / Bare metal)
- PostgreSQL service installed and running
- Access to the administrative `postgres` superuser account
- Basic SQL and Linux terminal familiarity

---

## Initialization Script Concepts Overview

| Concept | Description |
| :--- | :--- |
| **`init.sql`** | A standard initialization SQL script containing DDL and DML commands to automatically bootstrap database structure and seed data. |
| **Idempotency (`DROP TABLE IF EXISTS`)** | Ensures that re-running the script cleans up previous objects without raising errors, creating a repeatable environment. |
| **Constraints & Data Types** | Enforces integrity via `SERIAL`, `PRIMARY KEY`, `VARCHAR`, `NOT NULL`, `UNIQUE`, `DEFAULT`, and `CHECK`. |
| **Batch Execution (`psql` pipe / `-f`)** | Allows direct non-interactive execution of entire SQL scripts from the Linux bash terminal. |

---

## The `init.sql` Script Structure

```sql
-- ==========================================================
-- Lab 21: Database Initialization Script (init.sql)
-- Database: college
-- ==========================================================

-- 1. Clean up old schema if exists
DROP TABLE IF EXISTS students CASCADE;

-- 2. Create students table schema with constraints
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    major VARCHAR(50) DEFAULT 'General Studies',
    enrollment_date DATE DEFAULT CURRENT_DATE,
    gpa NUMERIC(3, 2) CHECK (gpa >= 0.0 AND gpa <= 4.0)
);

-- 3. Seed initial student records
INSERT INTO students (first_name, last_name, email, major, gpa) VALUES
('John', 'Doe', 'john.doe@college.edu', 'Computer Science', 3.85),
('Jane', 'Smith', 'jane.smith@college.edu', 'Electrical Engineering', 3.90),
('Alex', 'Johnson', 'alex.j@college.edu', 'Mechanical Engineering', 3.45),
('Emily', 'Davis', 'emily.d@college.edu', 'Mathematics', 3.95),
('Michael', 'Brown', 'michael.b@college.edu', 'Computer Science', 3.20);
```

---

## Commands Used

### 1. Create / Edit `init.sql`

```bash
nano init.sql
```

Opens the nano text editor in Linux to draft and save the SQL initialization script.

### 2. Verify Script Contents

```bash
cat init.sql
```

Displays the written initialization SQL script in the terminal.

### 3. Ensure the Target Database Exists

```bash
sudo -u postgres createdb college
```

Creates the target database `college` if it does not already exist.

### 4. Execute `init.sql` via Pipe Redirection

```bash
cat init.sql | sudo -u postgres psql -d college
```

Pipes the initialization file directly into `psql` against the `college` database, avoiding Unix user home directory permission issues.

*(Alternative file-based execution:)*
```bash
sudo -u postgres psql -d college -a -f /path/to/init.sql
```

### 5. Interactive Verification in `psql`

```bash
sudo -u postgres psql -d college
```

Connects to the `college` database prompt (`college=#`).

Inside `psql`:

```sql
-- List tables
\dt

-- Inspect table schema definition
\d students

-- Query all inserted student records
SELECT * FROM students;

-- Exit psql
\q
```

---

## Step-by-Step Walkthrough

### Step 1 — Create and Edit `init.sql`
Created the initialization script `init.sql` in the user's home directory containing table drops, table creation schema, and seed data insertion queries.

```bash
nano init.sql
```

### Step 2 — Create the College Database
Created the target database in PostgreSQL:

```bash
sudo -u postgres createdb college
```

### Step 3 — Execute the Initialization Script
Executed the SQL script against the `college` database:

```bash
cat init.sql | sudo -u postgres psql -d college
```

**Terminal Output:**
```text
NOTICE:  table "students" does not exist, skipping
DROP TABLE
CREATE TABLE
INSERT 0 5
```

### Step 4 — Verify Table Creation & Data Queries
1. Logged into PostgreSQL `college` database:
   ```bash
   sudo -u postgres psql -d college
   ```
2. Inspected relations and verified the `students` table:
   ```sql
   \dt
   \d students
   ```
3. Queried all seeded rows:
   ```sql
   SELECT * FROM students;
   ```
4. Exited the shell with `\q`.

---

## Screenshots

### 1. Script Creation & Setup
The screenshot below shows creating and setting up the initialization script in the terminal.

![Script Setup](screenshots/Screenshot%202026-08-21%20112314.png)

### 2. Command Execution & Database Setup
The screenshot below shows executing commands and configuring the PostgreSQL database.

![Command Execution](screenshots/Screenshot%202026-08-21%20112353.png)

### 3. Verification of Tables & Data Queries
The screenshot below shows the successful execution of `init.sql`, verifying the created `students` table structure with `\dt`, `\d students`, and querying all records using `SELECT * FROM students;`.

![Verification and Queries](screenshots/Screenshot%202026-08-21%20112742.png)

---

## Common Errors & Troubleshooting

### Error 1: `FATAL: database "college" does not exist`

**Cause:** The target database was not created before executing the script against it.  
**Fix:** Run `createdb` using the superuser account:
```bash
sudo -u postgres createdb college
```

### Error 2: `psql: error: init.sql: Permission denied`

**Cause:** Linux file permissions protect user home directories (`/home/user/`), preventing the system user `postgres` from accessing the file directly when invoked with `-f init.sql`.  
**Fix:** Pipe the file directly from the user's shell:
```bash
cat init.sql | sudo -u postgres psql -d college
```

---

## Key Learnings

- **Automated Bootstrapping:** `init.sql` scripts enable repeatable and automated database setup across development, testing, and production environments.
- **Data Integrity Constraints:** Using `CHECK`, `UNIQUE`, `NOT NULL`, and `DEFAULT` ensures valid data is entered into the database from day one.
- **Non-Interactive Execution:** `psql` supports batch execution through piping and file inputs (`-f`), which is essential for deployment pipelines and Docker containers.
- **Graceful Resets:** Using `DROP TABLE IF EXISTS ... CASCADE` allows idempotent reruns without schema collision errors.

---

## Result

The `init.sql` file was successfully created, executed, and verified on PostgreSQL for the `college` database. All table schemas and seed records were successfully created and queried.
