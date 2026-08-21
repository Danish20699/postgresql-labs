# 🐘 PostgreSQL Database Labs

Hands-on PostgreSQL database labs covering installation, schema design, DDL, DML, DQL queries, user management, constraints, initialization scripts, and relational database management on Linux.

---

## 📂 Labs Directory

| Lab # | Lab Title | Core Concepts Covered | Documentation |
| :--- | :--- | :--- | :--- |
| **01** | **Setup PostgreSQL & College Database** | Installation, service management, database creation, table schema, constraints (SERIAL, PRIMARY KEY, NOT NULL, UNIQUE), data insertion, queries | [View Lab 01](./01-setup-psql-and-create-db-for-college-with-student-table/01-setup-psql-and-create-db-for-college-with-student-table.md) |
| **02** | **DDL, DML, and DQL Commands** | Data Definition (CREATE, ALTER, DROP), Data Manipulation (INSERT, UPDATE, DELETE), Data Querying (SELECT, WHERE, ORDER BY, GROUP BY, LIMIT) | [View Lab 02](./02-ddl-dml-dql-commands/02-ddl-dml-dql-commands.md) |
| **03** | **User Management: Database Owner** | User & role creation, password authentication, database ownership assignment (OWNER), privileges, multi-user authentication, schema access | [View Lab 03](./03-user-management-creating-a-new-user-as-database-owner/03-user-management-creating-a-new-user-as-database-owner.md) |
| **21** | **Create init.sql File for College Database** | Database initialization script (`init.sql`), idempotent schema resets (`DROP TABLE IF EXISTS`), table constraints, automated data seeding, batch execution via `psql` piping | [View Lab 21](./21-create-initsql-file-for-college-database/21-create-initsql-file-for-college-database.md) |

---

## 🛠️ Prerequisites & Tech Stack
- **OS:** Ubuntu / Debian Linux
- **DBMS:** PostgreSQL
- **CLI Utility:** psql (PostgreSQL Interactive Terminal)
- **Service Management:** systemctl
