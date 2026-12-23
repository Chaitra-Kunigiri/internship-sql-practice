import sqlite3
import pandas as pd

# Step 1: Create an in-memory database
conn = sqlite3.connect(':memory:')
cursor = conn.cursor()

# Step 2: Create sales table
cursor.execute('''
CREATE TABLE sales (
    id INTEGER PRIMARY KEY,
    product TEXT,
    region TEXT,
    amount DECIMAL(10,2),
    sale_date DATE,
    quantity INTEGER,
    discount DECIMAL(4,2)
)
''')

# Step 3: Insert 12 records
cursor.executemany("INSERT INTO sales VALUES (?,?,?,?,?,?,?)", [
    (1, 'Laptop', 'North', 85000, '2026-01-15', 2, 0.05),
    (2, 'Phone', 'South', 45000, '2026-02-20', 5, 0.10),
    (3, 'Tablet', 'East', 32000, '2026-01-28', 3, 0.00),
    (4, 'Laptop', 'West', 85000, '2026-03-10', 1, 0.15),
    (5, 'Phone', 'North', 45000, '2026-02-05', 4, 0.05),
    (6, 'Headphones', 'South', 8000, '2026-03-15', 10, 0.00),
    (7, 'Tablet', 'North', 32000, '2026-04-01', 2, 0.08),
    (8, 'Laptop', 'East', 85000, '2026-01-20', 3, 0.10),
    (9, 'Phone', 'West', 45000, '2026-04-18', 6, 0.00),
    (10, 'Headphones', 'East', 8000, '2026-02-28', 8, 0.05),
    (11, 'Tablet', 'South', 32000, '2026-03-22', 1, 0.12),
    (12, 'Laptop', 'South', 85000, '2026-05-10', 2, None)
])

conn.commit()

# Step 4: Verify database records
result = pd.read_sql("SELECT * FROM sales", conn)

print("Sales database created successfully!")
print(result)


# Query 1: Display all sales records
result = pd.read_sql("SELECT * FROM sales", conn)
print("\nQuery 1: All Sales Records")
print(result)


# Query 2: Find Laptop sales
result = pd.read_sql(
    "SELECT * FROM sales WHERE product = 'Laptop'",
    conn
)
print("\nQuery 2: Laptop Sales")
print(result)


# Query 3: Find sales with an amount greater than 40000
result = pd.read_sql(
    "SELECT * FROM sales WHERE amount > 40000",
    conn
)
print("\nQuery 3: Sales Above 40000")
print(result)


# Query 4: Find North region sales above 40000
result = pd.read_sql(
    "SELECT * FROM sales WHERE region = 'North' AND amount > 40000",
    conn
)
print("\nQuery 4: North Region Sales Above 40000")
print(result)


# Query 5: Find Laptop or Phone sales
result = pd.read_sql(
    "SELECT * FROM sales WHERE product = 'Laptop' OR product = 'Phone'",
    conn
)
print("\nQuery 5: Laptop and Phone Sales")
print(result)


# Query 6: Find sales excluding South region
result = pd.read_sql(
    "SELECT * FROM sales WHERE NOT region = 'South'",
    conn
)
print("\nQuery 6: Sales Excluding South Region")
print(result)


# Query 7: Find products starting with L
result = pd.read_sql(
    "SELECT * FROM sales WHERE product LIKE 'L%'",
    conn
)
print("\nQuery 7: Products Starting With L")
print(result)


# Query 8: Find sales from North, South and East regions
result = pd.read_sql(
    "SELECT * FROM sales WHERE region IN ('North', 'South', 'East')",
    conn
)
print("\nQuery 8: Sales From Selected Regions")
print(result)


# Query 9: Find sales between 30000 and 50000
result = pd.read_sql(
    "SELECT * FROM sales WHERE amount BETWEEN 30000 AND 50000",
    conn
)
print("\nQuery 9: Sales Between 30000 and 50000")
print(result)


# Query 10: Find sales records with missing discounts
result = pd.read_sql(
    "SELECT * FROM sales WHERE discount IS NULL",
    conn
)
print("\nQuery 10: Sales With Missing Discounts")
print(result)



# Export North region sales to CSV
north_sales = pd.read_sql(
    "SELECT * FROM sales WHERE region = 'North'",
    conn
)
north_sales.to_csv('north_sales.csv', index=False)
print("\nNorth region sales exported successfully!")