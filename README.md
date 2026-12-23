# ScholarGrid — Campus Operations & Interactive DBMS Laboratory (26ECSC201)

A browser-native, zero-backend interactive DBMS workbench running a real **1,047-row BCNF Campus Database (`CampusDB`)** via **SQLite WebAssembly (`sql.js`)**, covering all 8 chapters (CO1–CO5) of Database Management Systems.

## Direct Reference Database Downloads

| Format | File Path | Description |
| :--- | :--- | :--- |
| **SQLite Binary (`.sqlite`)** | [`database/campus.sqlite`](database/campus.sqlite) | Prebuilt SQLite 3 database (9 BCNF tables, 1,047 rows, 4 Views, 5 Indexes, 1 Trigger) |
| **MySQL 8 Dump (`.sql`)** | [`database/campus_mysql.sql`](database/campus_mysql.sql) | Ready for `mysql -u root -p < campus_mysql.sql` |
| **SQLite SQL Dump (`.sql`)** | [`database/campus_sqlite.sql`](database/campus_sqlite.sql) | Full DDL + DML SQLite script |
| **Structured JSON (`.json`)** | [`database/campus_dataset.json`](database/campus_dataset.json) | Complete JSON export for NoSQL/API labs |
| **CSV Tables (`csv/`)** | [`database/csv/`](database/csv/) | Individual CSVs for all 9 relational tables |

## Quick GitHub Pages Deployment

1. Unzip `ScholarGrid_DBMS_GitHubPages.zip` and push all root files (`index.html`, `.nojekyll`, `css/`, `js/`, `database/`) to a public GitHub repository.
2. Go to **Settings → Pages → Source: Deploy from a branch (`main` / `root`) → Save**.
