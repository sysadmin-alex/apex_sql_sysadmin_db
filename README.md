# System Administration Database (Oracle PL/SQL)

A school database project built in **Oracle APEX** (SQL Workshop). It models a small
infrastructure: servers, the services running on them, backups, the admins who handle
incidents, and the incidents themselves. On top of the tables there are **8 PL/SQL
stored procedures** that validate, report, update and delete data.

## Entity relationship diagram (1:N)

![ER diagram](docs/one_to_many.png)

| Parent | Child | Relationship |
|---|---|---|
| `servers` | `services` | 1 server has many services |
| `servers` | `backups` | 1 server has many backups |
| `services` | `incidents` | 1 service has many incidents |
| `admins` | `incidents` | 1 admin handles many incidents |

## Tables

| Table | Columns |
|---|---|
| `servers` | `server_id` (PK), `hostname` (unique), `ip`, `os` |
| `admins` | `admin_id` (PK), `first_name`, `salary` |
| `services` | `service_id` (PK), `service_name`, `port`, `server_id` (FK) |
| `incidents` | `incident_id` (PK), `description`, `severity`, `opened_at`, `service_id` (FK), `admin_id` (FK) |
| `backups` | `backup_id` (PK), `directories`, `backup_date`, `server_id` (FK) |

## Procedures

| # | Procedure | What it does | Main concepts |
|---|---|---|---|
| 1 | [`add_server`](sql/procedures/01_add_server.sql) | Validates IP and hostname, then inserts a new server | `REGEXP_LIKE`, `IF/ELSE`, `INSERT`, `DUP_VAL_ON_INDEX` |
| 2 | [`give_raise`](sql/procedures/02_give_raise.sql) | Gives a % raise to admins below a salary limit | cursor, `FOR` loop, `%TYPE`, `UPDATE` |
| 3 | [`incidents_per_admin`](sql/procedures/03_incidents_per_admin.sql) | Lists admins with more than N incidents | cursor, `JOIN`, `GROUP BY`, `HAVING` |
| 4 | [`escalate_old_incidents`](sql/procedures/04_escalate_old_incidents.sql) | Raises severity of incidents older than 5 days | `SELECT INTO`, `UPDATE`, `SQL%ROWCOUNT` |
| 5 | [`salary_report`](sql/procedures/05_salary_report.sql) | Total, average, max and min salary, with names and ranking | `SUM/AVG/MAX/MIN`, `FETCH FIRST`, `FOR` loop |
| 6 | [`server_lookup_by_hostname`](sql/procedures/06_server_lookup_by_hostname.sql) | Shows the IP and OS of a server | `SELECT INTO`, `NO_DATA_FOUND` |
| 7 | [`server_per_os`](sql/procedures/07_server_per_os.sql) | Counts servers per operating system | cursor, `GROUP BY` |
| 8 | [`delete_server`](sql/procedures/08_delete_server.sql) | Deletes a server, handles missing IDs and foreign key errors | `DELETE`, `SQL%ROWCOUNT`, `SQLCODE`, `RAISE` |

## Project structure

```
.
├── README.md
├── docs/
│   └── one_to_many.png          # ER diagram
└── sql/
    ├── schema.sql               # tables + sample data (run once)
    ├── list_procedures.sql      # lists the procedures in the schema
    └── procedures/
        ├── 01_add_server.sql
        ├── 02_give_raise.sql
        ├── 03_incidents_per_admin.sql
        ├── 04_escalate_old_incidents.sql
        ├── 05_salary_report.sql
        ├── 06_server_lookup_by_hostname.sql
        ├── 07_server_per_os.sql
        └── 08_delete_server.sql
```

## How to run

1. In Oracle APEX open **SQL Workshop → SQL Scripts**, upload `sql/schema.sql` and run it **once**.
2. Create each procedure by running its file from `sql/procedures/`. Each file should report **"Procedure created"**.
3. Call a procedure from **SQL Commands** with an anonymous block. The examples are at the bottom of every file, for example:

   ```sql
   BEGIN
       server_lookup_by_hostname('node1.lan.com');
   END;
   ```

4. Open the **DBMS Output** tab below the results to see what the procedure printed.
5. To list the created procedures, run `sql/list_procedures.sql`.

## Notes

- Hostnames must follow the pattern `nodeN.lan.com` and IPs must be four dot-separated numbers (`add_server`).
- `delete_server` fails with `ORA-02292` for servers 1 to 6, because they have services or backups. The procedure catches this error and prints a message instead. A server you added yourself with `add_server` (for example ID 7) can be deleted.
- `give_raise`, `escalate_old_incidents` and `delete_server` change data and commit. Running them twice applies the change twice (raise or severity), so re-create the sample data if you want to start from scratch.

## Tech

Oracle Database, Oracle APEX, SQL, PL/SQL
