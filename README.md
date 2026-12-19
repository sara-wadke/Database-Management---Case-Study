# Online Shopping Website – DBMS Case Study 11

**Student:** Sara Wadke  
**Roll No.:** 41  
**DBMS:** PostgreSQL

## What is this project?
This project is a small database for an online shopping website. It stores customers, their addresses, product categories, products, orders, order items, payments, reviews and returns.

## Files
- `sql/complete_project.sql` – creates all tables, inserts sample records, runs the required and extra queries, and creates the stock trigger.
- `sql/trigger_test.sql` – safely tests the stock trigger using a transaction.
- `docs/viva_notes.txt` – short explanations for viva.
- `screenshots/` – save your own screenshots of real PostgreSQL query outputs here.

## How to run it (Mac / PostgreSQL)
1. Open PostgreSQL (pgAdmin Query Tool or Terminal `psql`).
2. Create a new database named `online_shopping`.
3. Open `sql/complete_project.sql`.
4. Run the whole file from top to bottom.
5. If using Terminal, first connect:
   `psql -U postgres -d online_shopping`
   (Use your own PostgreSQL username if it is different.)
6. You can run individual SELECT queries again to capture clear screenshots.

**Important:** Run this in a new project database. The first section drops the project's tables so it can rebuild them cleanly. Do not run it in a database containing other important tables.

## How to test the trigger
Open `sql/trigger_test.sql` and run it after `complete_project.sql`.
It starts a transaction, inserts one new order item, shows the reduced stock, and rolls back. `ROLLBACK` restores the original stock, so the test does not permanently change your sample data.

## Important case-study queries
- Q1: Products in a category with price and average rating.
- Q2: Total sales for each category in the current month.
- Q3: Products whose stock is below 10.
- Q4: Trigger that reduces stock when a new order item is inserted.

## Main tables in simple words
- `customers`: people who buy products.
- `addresses`: customer delivery addresses.
- `categories`: product groups such as Electronics and Books.
- `products`: items available for sale.
- `orders`: orders placed by customers.
- `order_items`: products and quantities inside each order.
- `payments`: payment information for each order.
- `reviews`: customer ratings and comments.
- `returns`: returned order items.

## Screenshot submission
Capture actual query output from PostgreSQL. On Mac, press `Shift + Command + 4`, then drag over the SQL query and its result grid/terminal output. Save the screenshots in the `screenshots` folder. Do not submit the sample expected-output text as if it were a real database screenshot.
# Database-Management---Case-Study
