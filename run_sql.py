# ==========================================
# CYNARIS INTERNSHIP
# WEEK 1 - DAY 2: SQL JOINS
# Python SQL Execution Script
# ==========================================

import sqlite3
import os

# ------------------------------------------
# 1. Database Configuration
# ------------------------------------------

BASE_DIR = os.path.dirname(os.path.abspath(__file__))

DB_PATH = os.path.join(BASE_DIR, "joins_practice.db")
SQL_PATH = os.path.join(BASE_DIR, "queries_day2.sql")

conn = sqlite3.connect(DB_PATH)
cursor = conn.cursor()

print("=" * 65)
print("          CYNARIS SQL INTERNSHIP")
print("          WEEK 1 - DAY 2: SQL JOINS")
print("=" * 65)


# ------------------------------------------
# 2. Read SQL File
# ------------------------------------------

with open(SQL_PATH, "r", encoding="utf-8") as file:
    sql_content = file.read()


# ------------------------------------------
# 3. Execute Database Setup Statements
# ------------------------------------------

# Execute DROP, CREATE and INSERT statements.
# These statements prepare the database.

setup_statements = []

join_queries = []

# Remove SQL comments safely for this assignment.
cleaned_lines = []

for line in sql_content.splitlines():

    stripped_line = line.strip()

    if stripped_line.startswith("--"):
        continue

    if stripped_line:
        cleaned_lines.append(line)

cleaned_sql = "\n".join(cleaned_lines)

# Split SQL statements using semicolons.
statements = [
    statement.strip()
    for statement in cleaned_sql.split(";")
    if statement.strip()
]

for statement in statements:

    normalized = statement.upper().strip()

    if normalized.startswith("SELECT"):

        join_queries.append(statement)

    else:

        setup_statements.append(statement)


# ------------------------------------------
# 4. Execute Setup Statements
# ------------------------------------------

print("\n[1] DATABASE SETUP")
print("-" * 65)

for statement in setup_statements:

    cursor.execute(statement)

conn.commit()

print("Tables created and records inserted successfully.")


# ------------------------------------------
# 5. Display Employee Records
# ------------------------------------------

print("\n[2] EMPLOYEE TABLE")
print("-" * 65)

cursor.execute("SELECT * FROM employees")

for row in cursor.fetchall():
    print(row)


# ------------------------------------------
# 6. Display Department Records
# ------------------------------------------

print("\n[3] DEPARTMENT TABLE")
print("-" * 65)

cursor.execute("SELECT * FROM departments")

for row in cursor.fetchall():
    print(row)


# ------------------------------------------
# 7. Execute JOIN Queries
# ------------------------------------------

query_names = [
    "INNER JOIN",
    "LEFT JOIN",
    "RIGHT JOIN",
    "FULL OUTER JOIN",
    "EMPLOYEE PROJECT JOIN"
]

print("\n" + "=" * 65)
print("                 SQL JOIN RESULTS")
print("=" * 65)

for index, query in enumerate(join_queries):

    name = (
        query_names[index]
        if index < len(query_names)
        else f"QUERY {index + 1}"
    )

    print("\n" + "=" * 65)
    print(name)
    print("=" * 65)

    try:

        cursor.execute(query)

        columns = [
            description[0]
            for description in cursor.description
        ]

        print(" | ".join(columns))
        print("-" * 65)

        rows = cursor.fetchall()

        for row in rows:
            print(row)

        print("-" * 65)
        print("Total Rows:", len(rows))

    except sqlite3.Error as error:

        print("SQL ERROR:", error)


# ------------------------------------------
# 8. Close Database Connection
# ------------------------------------------

conn.close()

print("\n" + "=" * 65)
print("DAY 2 SQL JOINS EXECUTION COMPLETED!")
print("=" * 65)