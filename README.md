# Library Management System

A small library database project built with Oracle SQL and a Python web interface. The app lets you browse and sort library tables, edit or delete records, run example queries, view statistics, and see database views.

## What you need

- Python 3
- Oracle Database XE running on your computer
- Oracle SQL Developer (or another tool that can run SQL scripts)
- Git

The app connects to Oracle at `localhost:1521/XE`. Oracle XE must be running on that address for the default connection settings to work.

## 1. Clone the project

Replace `<repository-url>` with the URL of this repository:

```bash
git clone <repository-url>
cd Library-Management-System-Database
```

## 2. Set up the database

1. Start Oracle XE.
2. Create or choose an Oracle database user for this project. The user needs permission to create tables and views.
3. Open `scriptProiect.sql` in SQL Developer and connect as that user.
4. Run the whole script once. It creates the tables and inserts example data.

The Python app currently uses the Oracle username `C##VALI` and the service `localhost:1521/XE`. In `interfataBD.py`, update the connection settings in `get_db_connection()` to match your Oracle username and password if needed. Do not commit your real database password to a public repository.

Run the SQL script only once in a new schema. Running it again in the same schema will report errors because the tables already exist.

## 3. Install the Python packages

From the project folder, create and activate a virtual environment:

**Windows (PowerShell):**

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
```

**macOS / Linux:**

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Then install the packages used by the app:

```bash
python -m pip install streamlit oracledb pandas plotly
```

## 4. Run the interface

Make sure Oracle XE is running and the connection settings are correct, then run:

```bash
streamlit run interfataBD.py
```

Streamlit will open the app in your browser. If it does not open automatically, visit the local URL shown in the terminal (usually `http://localhost:8501`).

## Using the app

Use the sidebar to choose a page:

- **Home** — project introduction
- **List and Sort** — display and sort database table contents
- **Modify Data** — update or delete a record
- **Complex Query** — run a query joining multiple tables
- **Statistics** — show book counts by literary genre
- **Cascade Delete** — demonstrate deletion of related loan records
- **Views** — create and display Oracle views

The edit and delete pages change the database. Use a test database if you do not want to change your data.

## Troubleshooting

- **Connection error:** Check that Oracle XE is running, the service name is `XE`, and the username and password in `get_db_connection()` are correct.
- **Missing tables or SQL errors:** Run `scriptProiect.sql` in the same Oracle schema used by the app.
- **`streamlit` is not recognized:** Activate the virtual environment and run `python -m streamlit run interfataBD.py` instead.
