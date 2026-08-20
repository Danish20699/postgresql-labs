# PostgreSQL User Management: Creating a New User as Database Owner

## Objective

To learn and practice PostgreSQL user and role management on Ubuntu Linux, create a dedicated database user with password authentication, create a new database, assign full database ownership to the new user, manage privileges, and authenticate as the new database owner to perform schema operations.

## Prerequisites

- Ubuntu / Debian Linux system
- PostgreSQL installed and running
- Access to the administrative `postgres` superuser account
- Basic SQL and terminal knowledge

---

## PostgreSQL Roles & Privileges Overview

| Concept | Description |
| :--- | :--- |
| **Role / User** | In PostgreSQL, users are roles that possess the `LOGIN` privilege by default (`CREATE USER` is an alias for `CREATE ROLE ... LOGIN`). |
| **Database Owner** | The owner of a database has automatic administrative control over all objects, schemas, and tables within that database. |
| **Superuser (`postgres`)** | The default administrative account with unrestricted permissions across the entire database cluster. |

---

## Commands Used

### 1. Connect to PostgreSQL as Superuser

```bash
sudo -i -u postgres psql
```

Enters the PostgreSQL interactive terminal as the administrative `postgres` superuser (`postgres=#`).

### 2. Create a Dedicated Database User

```sql
CREATE USER dev_user WITH PASSWORD 'password123';
```

Creates a new user named `dev_user` with password-based authentication enabled.

### 3. Create a New Database with Owner Assigned

```sql
CREATE DATABASE project_db OWNER dev_user;
```

Creates a new database named `project_db` and directly designates `dev_user` as its owner.

*(Alternative if the database already exists:)*
```sql
ALTER DATABASE project_db OWNER TO dev_user;
```

### 4. Grant Database Privileges

```sql
GRANT ALL PRIVILEGES ON DATABASE project_db TO dev_user;
```

Grants all relational database privileges on `project_db` to `dev_user`.

### 5. Inspect Users and Database Ownership

```sql
\du
\l
```

- `\du`: Lists all database roles/users along with their attributes.
- `\l`: Lists all databases along with their respective owners, encoding, and access privileges.

### 6. Grant Schema Privileges (PostgreSQL 15+)

```sql
\c project_db
GRANT ALL ON SCHEMA public TO dev_user;
```

Ensures that `dev_user` has full table creation permissions on the `public` schema.

### 7. Connect as the New Database Owner

```sql
\c "host=localhost dbname=project_db user=dev_user"
```

Switches the active connection inside `psql` to `project_db` authenticated as `dev_user` via TCP socket with password.

*(Alternative from Linux terminal:)*
```bash
psql -U dev_user -d project_db -h localhost -W
```

### 8. Test Ownership Privileges (Create Table & Insert)

```sql
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',
    created_at DATE DEFAULT CURRENT_DATE
);

INSERT INTO tasks (title, status) VALUES
('Initialize Database Schema', 'Completed'),
('Configure User Permissions', 'Completed'),
('Deploy Web Application', 'In Progress');

SELECT * FROM tasks;
```

Verifies that the new owner can independently construct tables, insert records, and query data inside their owned database.

### 9. Exit `psql`

```sql
\q
```

---

## Step-by-Step Walkthrough

### Step 1 — Enter PostgreSQL Shell
Logged into the PostgreSQL shell using the administrative account:

```bash
sudo -i -u postgres psql
```

### Step 2 — Create the New User
Created `dev_user` with a secure password:

```sql
CREATE USER dev_user WITH PASSWORD 'password123';
```

### Step 3 — Create Database and Assign Ownership
Created `project_db` and assigned `dev_user` as the database owner:

```sql
CREATE DATABASE project_db OWNER dev_user;
GRANT ALL PRIVILEGES ON DATABASE project_db TO dev_user;
```

### Step 4 — Verify Role & Database Ownership
1. Verified that `dev_user` appears in the roles list:
   ```sql
   \du
   ```
2. Verified that `project_db` displays `dev_user` under the **Owner** column:
   ```sql
   \l
   ```

### Step 5 — Configure Schema Privileges & Authenticate as Owner
1. Granted schema access to `dev_user`:
   ```sql
   \c project_db
   GRANT ALL ON SCHEMA public TO dev_user;
   ```
2. Authenticated as `dev_user`:
   ```sql
   \c "host=localhost dbname=project_db user=dev_user"
   ```
   The prompt updated to `project_db=>` (standard non-superuser prompt).

### Step 6 — Execute Schema Operations as Owner
Created the `tasks` table, inserted sample records, and queried the data:

```sql
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',
    created_at DATE DEFAULT CURRENT_DATE
);

INSERT INTO tasks (title, status) VALUES
('Initialize Database Schema', 'Completed'),
('Configure User Permissions', 'Completed'),
('Deploy Web Application', 'In Progress');

SELECT * FROM tasks;
```

### Step 7 — Exit the Shell
```sql
\q
```

---

## Screenshots

### 1. User Creation & Prompt Handling
The screenshot below shows executing user creation commands and managing PostgreSQL terminal prompts.

![User Creation](screenshots/Screenshot%202026-08-20%20233143.png)

### 2. User & Database Owner Creation
The screenshot below shows creating `dev_user`, creating `project_db OWNER dev_user`, and granting full database privileges.

![Create Database Owner](screenshots/Screenshot%202026-08-20%20233929.png)

### 3. Verification with `\du` and `\l`
The screenshot below shows verifying that `dev_user` is registered in `\du` and listed as the official owner of `project_db` in `\l`.

![Verify Role and Ownership](screenshots/Screenshot%202026-08-20%20233944.png)

### 4. Authenticate as Owner & Perform Table Operations
The screenshot below shows authenticating as `dev_user`, creating the `tasks` table, inserting records, and querying the data with `SELECT * FROM tasks;`.

![Authenticate as Owner and Table Operations](screenshots/Screenshot%202026-08-20%20234647.png)

---

## Common Errors & Fixes

### Error 1: `FATAL: Peer authentication failed for user "dev_user"`

**Cause:** By default, local Unix socket connections look for a matching Ubuntu Linux system user.  
**Fix:** Connect over `localhost` to use password authentication:
```sql
\c "host=localhost dbname=project_db user=dev_user"
```
Or from bash:
```bash
psql -U dev_user -d project_db -h localhost -W
```

### Error 2: `ERROR: permission denied for schema public (PostgreSQL 15+)`

**Cause:** In PostgreSQL 15 and newer, default `CREATE` privilege on the `public` schema is restricted for non-superusers.  
**Fix:** As superuser (`postgres`), grant schema permissions:
```sql
\c project_db
GRANT ALL ON SCHEMA public TO dev_user;
```

---

## Key Learnings

- **User / Role Concept:** PostgreSQL treats users and roles interchangeably; `CREATE USER` includes `LOGIN` rights.
- **Ownership Model:** Database owners possess inherent rights to create tables, alter schemas, and manage access within their database without superuser intervention.
- **Principle of Least Privilege:** Creating dedicated non-superuser accounts for applications and developers isolates risks and protects database cluster integrity.
- **Inspection Utilities:** `\du` inspects user roles and attributes, while `\l` inspects database list and ownership assignments.

---

## Result

A dedicated non-superuser (`dev_user`) was successfully created and designated as the owner of `project_db`. Ownership and role assignments were verified using `\du` and `\l`, and the user successfully authenticated and performed table creation, record insertion, and queries.
