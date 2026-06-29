
SQL*Plus: Release 11.2.0.2.0 Production on Mon Jun 29 22:40:47 2026

Copyright (c) 1982, 2014, Oracle.  All rights reserved.

SQL> connect system
Enter password:
Connected.
SQL> SET LINESIZE 200;
SQL> SET PAGESIZE 100;
SQL> -- Drop tables if they already exist
SQL> DROP TABLE order_items;

Table dropped.

SQL> DROP TABLE orders;

Table dropped.

SQL> DROP TABLE products;
DROP TABLE products
           *
ERROR at line 1:
ORA-00942: table or view does not exist


SQL> DROP TABLE categories;
DROP TABLE categories
           *
ERROR at line 1:
ORA-00942: table or view does not exist


SQL> DROP TABLE customers;

Table dropped.

SQL> -- Customers table
SQL> CREATE TABLE customers (
  2      customer_id NUMBER PRIMARY KEY,
  3      customer_name VARCHAR2(100),
  4      city VARCHAR2(50)
  5  );

Table created.

SQL> -- Categories table
SQL> CREATE TABLE categories (
  2      category_id NUMBER PRIMARY KEY,
  3      category_name VARCHAR2(100),
  4      parent_category_id NUMBER,
  5      CONSTRAINT fk_parent_category
  6          FOREIGN KEY (parent_category_id)
  7          REFERENCES categories(category_id)
  8  );

Table created.

SQL> -- Products table
SQL> CREATE TABLE products (
  2      product_id NUMBER PRIMARY KEY,
  3      product_name VARCHAR2(100),
  4      category_id NUMBER,
  5      price NUMBER(10,2),
  6      CONSTRAINT fk_product_category
  7          FOREIGN KEY (category_id)
  8          REFERENCES categories(category_id)
  9  );

Table created.

SQL> -- Orders table
SQL> CREATE TABLE orders (
  2      order_id NUMBER PRIMARY KEY,
  3      customer_id NUMBER,
  4      order_date DATE,
  5      CONSTRAINT fk_order_customer
  6          FOREIGN KEY (customer_id)
  7          REFERENCES customers(customer_id)
  8  );

Table created.

SQL> -- Order Items table
SQL> CREATE TABLE order_items (
  2      order_item_id NUMBER PRIMARY KEY,
  3      order_id NUMBER,
  4      product_id NUMBER,
  5      quantity NUMBER,
  6      unit_price NUMBER(10,2),
  7      CONSTRAINT fk_item_order
  8          FOREIGN KEY (order_id)
  9          REFERENCES orders(order_id),
 10      CONSTRAINT fk_item_product
 11          FOREIGN KEY (product_id)
 12          REFERENCES products(product_id)
 13  );

Table created.

SQL> -- Insert customers
SQL> INSERT INTO customers VALUES (1, 'Mohamed Hassan', 'Kigali');

1 row created.

SQL> INSERT INTO customers VALUES (2, 'Amina Grace', 'Gasabo');

1 row created.

SQL> INSERT INTO customers VALUES (3, 'Jean Paul', 'Kicukiro');

1 row created.

SQL> INSERT INTO customers VALUES (4, 'Sarah Uwase', 'Nyarugenge');

1 row created.

SQL> INSERT INTO customers VALUES (5, 'David Mugisha', 'Kigali');

1 row created.

SQL>
SQL> -- Insert categories
SQL> INSERT INTO categories VALUES (1, 'Electronics', NULL);

1 row created.

SQL> INSERT INTO categories VALUES (2, 'Computers', 1);

1 row created.

SQL> INSERT INTO categories VALUES (3, 'Phones', 1);

1 row created.

SQL> INSERT INTO categories VALUES (4, 'Accessories', 1);

1 row created.

SQL>
SQL> -- Insert products
SQL> INSERT INTO products VALUES (1, 'Laptop', 2, 850000);

1 row created.

SQL> INSERT INTO products VALUES (2, 'Desktop Computer', 2, 650000);

1 row created.

SQL> INSERT INTO products VALUES (3, 'Smartphone', 3, 450000);

1 row created.

SQL> INSERT INTO products VALUES (4, 'Keyboard', 4, 30000);

1 row created.

SQL> INSERT INTO products VALUES (5, 'Mouse', 4, 15000);

1 row created.

SQL> -- Insert orders
SQL> INSERT INTO orders VALUES (1, 1, DATE '2026-06-01');

1 row created.

SQL> INSERT INTO orders VALUES (2, 2, DATE '2026-06-02');

1 row created.

SQL> INSERT INTO orders VALUES (3, 3, DATE '2026-06-03');

1 row created.

SQL> INSERT INTO orders VALUES (4, 1, DATE '2026-06-04');

1 row created.

SQL> INSERT INTO orders VALUES (5, 4, DATE '2026-06-05');

1 row created.

SQL> INSERT INTO orders VALUES (6, 5, DATE '2026-06-06');

1 row created.

SQL> -- Insert order items
SQL> INSERT INTO order_items VALUES (1, 1, 1, 1, 850000);

1 row created.

SQL> INSERT INTO order_items VALUES (2, 1, 4, 2, 30000);

1 row created.

SQL> INSERT INTO order_items VALUES (3, 2, 3, 1, 450000);

1 row created.

SQL> INSERT INTO order_items VALUES (4, 2, 5, 3, 15000);

1 row created.

SQL> INSERT INTO order_items VALUES (5, 3, 2, 1, 650000);

1 row created.

SQL> INSERT INTO order_items VALUES (6, 4, 3, 2, 450000);

1 row created.

SQL> INSERT INTO order_items VALUES (7, 5, 4, 5, 30000);

1 row created.

SQL> INSERT INTO order_items VALUES (8, 6, 1, 1, 850000);

1 row created.

SQL> INSERT INTO order_items VALUES (9, 6, 5, 2, 15000);

1 row created.

SQL>
SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM customers;

CUSTOMER_ID CUSTOMER_NAME                                                     CITY
----------- ---------------------------------------------------------------------------------------------------- --------------------------------------------------
          1 Mohamed Hassan                                                    Kigali
          2 Amina Grace                                                       Gasabo
          3 Jean Paul                                                         Kicukiro
          4 Sarah Uwase                                                       Nyarugenge
          5 David Mugisha                                                     Kigali

SQL> SELECT * FROM products;

PRODUCT_ID PRODUCT_NAME                                                      CATEGORY_ID       PRICE
---------- ---------------------------------------------------------------------------------------------------- ----------- ----------
         1 Laptop                                                              2      850000
         2 Desktop Computer                                                    2      650000
         3 Smartphone                                                          3      450000
         4 Keyboard                                                            4       30000
         5 Mouse                                                               4       15000

SQL> SELECT * FROM orders;

  ORDER_ID CUSTOMER_ID ORDER_DAT
---------- ----------- ---------
         1           1 01-JUN-26
         2           2 02-JUN-26
         3           3 03-JUN-26
         4           1 04-JUN-26
         5           4 05-JUN-26
         6           5 06-JUN-26

6 rows selected.
SQL> SELECT * FROM order_items;3
  2  1
  3  laptop
  4  mouse
  5  keyboard
  6  smartphone
SQL> -- Simple CTE: Calculate total amount for each order
SQL> WITH order_totals AS (
  2      SELECT
  3          order_id,
  4          SUM(quantity * unit_price) AS total_amount
  5      FROM order_items
  6      GROUP BY order_id
  7  )
  8  SELECT *
  9  FROM order_totals
 10  ORDER BY order_id;

  ORDER_ID TOTAL_AMOUNT
---------- ------------
         1       910000
         2       495000
         3       650000
         4       900000
         5       150000
         6       880000

6 rows selected.

SQL> -- Multiple CTEs: Calculate order totals, then classify orders
SQL> WITH order_totals AS (
  2      SELECT
  3          order_id,
  4          SUM(quantity * unit_price) AS total_amount
  5      FROM order_items
  6      GROUP BY order_id
  7  ),
  8  order_status AS (
  9      SELECT
 10          order_id,
 11          total_amount,
 12          CASE
 13              WHEN total_amount >= 800000 THEN 'High Value Order'
 14              WHEN total_amount >= 400000 THEN 'Medium Value Order'
 15              ELSE 'Low Value Order'
 16          END AS order_category
 17      FROM order_totals
 18  )
 19  SELECT *
 20  FROM order_status
 21  ORDER BY total_amount DESC;

  ORDER_ID TOTAL_AMOUNT ORDER_CATEGORY
---------- ------------ ------------------
         1       910000 High Value Order
         4       900000 High Value Order
         6       880000 High Value Order
         3       650000 Medium Value Order
         2       495000 Medium Value Order
         5       150000 Low Value Order

6 rows selected.

SQL>SQL> -- Recursive CTE: Show category hierarchy
SQL> WITH category_tree (category_id, category_name, parent_category_id, level_no) AS (
  2      SELECT
  3          category_id,
  4          category_name,
  5          parent_category_id,
  6          1 AS level_no
  7      FROM categories
  8      WHERE parent_category_id IS NULL
  9
SQL>     UNION ALL
SP2-0042: unknown command "UNION ALL" - rest of line ignored.
SQL>
SQL>     SELECT
  2          c.category_id,
  3          c.category_name,
  4          c.parent_category_id,
  5          ct.level_no + 1
  6      FROM categories c
  7      JOIN category_tree ct
  8          ON c.parent_category_id = ct.category_id
  9
 10  SELECT
 11      category_id,
 12      category_name,
 13      parent_category_id,
 14      level_no
 15  FROM category_tree
 16  ORDER BY level_no, category_id;
SQL> -- CTE with aggregation: Calculate total sales by customer
SQL> WITH customer_sales AS (
  2      SELECT
  3          c.customer_id,
  4          c.customer_name,
  5          SUM(oi.quantity * oi.unit_price) AS total_spent
  6      FROM customers c
  7      JOIN orders o ON c.customer_id = o.customer_id
  8      JOIN order_items oi ON o.order_id = oi.order_id
  9      GROUP BY c.customer_id, c.customer_name
 10  )
 11  SELECT *
 12  FROM customer_sales
 13  ORDER BY total_spent DESC;

CUSTOMER_ID CUSTOMER_NAME                                                                                        TOTAL_SPENT
----------- ---------------------------------------------------------------------------------------------------- -----------
          1 Mohamed Hassan                                                                                           1810000
          5 David Mugisha                                                                                             880000
          3 Jean Paul                                                                                                 650000
          2 Amina Grace                                                                                               495000
          4 Sarah Uwase                                                                                               150000

SQL>
SQL> -- CTE combined with JOIN: Show order totals with customer names
SQL> WITH order_totals AS (
  2      SELECT
  3          order_id,
  4          SUM(quantity * unit_price) AS total_amount
  5      FROM order_items
  6      GROUP BY order_id
  7  )
  8  SELECT
  9      o.order_id,
 10      c.customer_name,
 11      o.order_date,
 12      ot.total_amount
 13  FROM orders o
 14  JOIN customers c ON o.customer_id = c.customer_id
 15  JOIN order_totals ot ON o.order_id = ot.order_id
 16  ORDER BY ot.total_amount DESC;

  ORDER_ID CUSTOMER_NAME                                                                                        ORDER_DAT TOTAL_AMOUNT
---------- ---------------------------------------------------------------------------------------------------- --------- ------------
         1 Mohamed Hassan                                                                                       01-JUN-26       910000
         4 Mohamed Hassan                                                                                       04-JUN-26       900000
         6 David Mugisha                                                                                        06-JUN-26       880000
         3 Jean Paul                                                                                            03-JUN-26       650000
         2 Amina Grace                                                                                          02-JUN-26       495000
         5 Sarah Uwase                                                                                          05-JUN-26       150000

6 rows selected.

SQL>

SQL> -- ROW_NUMBER: Give each customer a unique position based on total spending
SQL> WITH customer_sales AS (
  2      SELECT
  3          c.customer_name,
  4          SUM(oi.quantity * oi.unit_price) AS total_spent
  5      FROM customers c
  6      JOIN orders o ON c.customer_id = o.customer_id
  7      JOIN order_items oi ON o.order_id = oi.order_id
  8      GROUP BY c.customer_name
  9  )
 10  SELECT
 11      customer_name,
 12      total_spent,
 13      ROW_NUMBER() OVER (ORDER BY total_spent DESC) AS row_number_position
 14  FROM customer_sales;

CUSTOMER_NAME                                                                                        TOTAL_SPENT ROW_NUMBER_POSITION
---------------------------------------------------------------------------------------------------- ----------- -------------------
Mohamed Hassan                                                                                           1810000                   1
David Mugisha                                                                                             880000                   2
Jean Paul                                                                                                 650000                   3
Amina Grace                                                                                               495000                   4
Sarah Uwase                                                                                               150000                   5

SQL>
SQL> -- ROW_NUMBER: Give each customer a unique position based on total spending
SQL> WITH customer_sales AS (
  2      SELECT
  3          c.customer_name,
  4          SUM(oi.quantity * oi.unit_price) AS total_spent
  5      FROM customers c
  6      JOIN orders o ON c.customer_id = o.customer_id
  7      JOIN order_items oi ON o.order_id = oi.order_id
  8      GROUP BY c.customer_name
  9  )
 10  SELECT
 11      customer_name,
 12      total_spent,
 13      ROW_NUMBER() OVER (ORDER BY total_spent DESC) AS row_number_position
 14  FROM customer_sales;

CUSTOMER_NAME                                                                                        TOTAL_SPENT ROW_NUMBER_POSITION
---------------------------------------------------------------------------------------------------- ----------- -------------------
Mohamed Hassan                                                                                           1810000                   1
David Mugisha                                                                                             880000                   2
Jean Paul                                                                                                 650000                   3
Amina Grace                                                                                               495000                   4
Sarah Uwase                                                                                               150000                   5

SQL> -- RANK: Rank customers by total spending
SQL> WITH customer_sales AS (
  2      SELECT
  3          c.customer_name,
  4          SUM(oi.quantity * oi.unit_price) AS total_spent
  5      FROM customers c
  6      JOIN orders o ON c.customer_id = o.customer_id
  7      JOIN order_items oi ON o.order_id = oi.order_id
  8      GROUP BY c.customer_name
  9  )
 10  SELECT
 11      customer_name,
 12      total_spent,
 13      RANK() OVER (ORDER BY total_spent DESC) AS sales_rank
 14  FROM customer_sales;

CUSTOMER_NAME                                                                                        TOTAL_SPENT SALES_RANK
---------------------------------------------------------------------------------------------------- ----------- ----------
Mohamed Hassan                                                                                           1810000          1
David Mugisha                                                                                             880000          2
Jean Paul                                                                                                 650000          3
Amina Grace                                                                                               495000          4
Sarah Uwase                                                                                               150000          5

SQL> -- DENSE_RANK: Rank customers without skipping rank numbers
SQL> WITH customer_sales AS (
  2      SELECT
  3          c.customer_name,
  4          SUM(oi.quantity * oi.unit_price) AS total_spent
  5      FROM customers c
  6      JOIN orders o ON c.customer_id = o.customer_id
  7      JOIN order_items oi ON o.order_id = oi.order_id
  8      GROUP BY c.customer_name
  9  )
 10  SELECT
 11      customer_name,
 12      total_spent,
 13      DENSE_RANK() OVER (ORDER BY total_spent DESC) AS dense_sales_rank
 14  FROM customer_sales;
SQL> -- SUM OVER: Show each order and the grand total sales
SQL> WITH order_totals AS (
  2      SELECT
  3          order_id,
  4          SUM(quantity * unit_price) AS total_amount
  5      FROM order_items
  6      GROUP BY order_id
  7  )
  8  SELECT
  9      order_id,
 10      total_amount,
 11      SUM(total_amount) OVER () AS grand_total_sales
 12  FROM order_totals
 13  ORDER BY order_id;

  ORDER_ID TOTAL_AMOUNT GRAND_TOTAL_SALES
---------- ------------ -----------------
         1       910000           3985000
         2       495000           3985000
         3       650000           3985000
         4       900000           3985000
         5       150000           3985000
         6       880000           3985000

6 rows selected.

SQL>
6 rows selected.

SQL> -- AVG OVER: Compare each order with average order value
SQL> WITH order_totals AS (
  2      SELECT
  3          order_id,
  4          SUM(quantity * unit_price) AS total_amount
  5      FROM order_items
  6      GROUP BY order_id
  7  )
  8  SELECT
  9      order_id,
 10      total_amount,
 11      AVG(total_amount) OVER () AS average_order_value
 12  FROM order_totals
 13  ORDER BY order_id;

  ORDER_ID TOTAL_AMOUNT AVERAGE_ORDER_VALUE
---------- ------------ -------------------
         1       910000          664166.667
         2       495000          664166.667
         3       650000          664166.667
         4       900000          664166.667
         5       150000          664166.667
         6       880000          664166.667

6 rows selected.

SQL>
6 rows selected.

SQL> -- MIN OVER: Show the smallest order amount beside each order
SQL> WITH order_totals AS (
  2      SELECT
  3          order_id,
  4          SUM(quantity * unit_price) AS total_amount
  5      FROM order_items
  6      GROUP BY order_id
  7  )
  8  SELECT
  9      order_id,
 10      total_amount,
 11      MIN(total_amount) OVER () AS minimum_order_value
 12  FROM order_totals
 13  ORDER BY order_id;

  ORDER_ID TOTAL_AMOUNT MINIMUM_ORDER_VALUE
---------- ------------ -------------------
         1       910000              150000
         2       495000              150000
         3       650000              150000
         4       900000              150000
         5       150000              150000
         6       880000              150000
SQL> -- MAX OVER: Show the largest order amount beside each order
SQL> WITH order_totals AS (
  2      SELECT
  3          order_id,
  4          SUM(quantity * unit_price) AS total_amount
  5      FROM order_items
  6      GROUP BY order_id
  7  )
  8  SELECT
  9      order_id,
 10      total_amount,
 11      MAX(total_amount) OVER () AS maximum_order_value
 12  FROM order_totals
 13  ORDER BY order_id;

  ORDER_ID TOTAL_AMOUNT MAXIMUM_ORDER_VALUE
---------- ------------ -------------------
         1       910000              910000
         2       495000              910000
         3       650000              910000
         4       900000              910000
         5       150000              910000
         6       880000              910000

6 rows selected.

SQL>
SQL> -- MAX OVER: Show the largest order amount beside each order
SQL> WITH order_totals AS (
  2      SELECT
  3          order_id,
  4          SUM(quantity * unit_price) AS total_amount
  5      FROM order_items
  6      GROUP BY order_id
  7  )
  8  SELECT
  9      order_id,
 10      total_amount,
 11      MAX(total_amount) OVER () AS maximum_order_value
 12  FROM order_totals
 13  ORDER BY order_id;

  ORDER_ID TOTAL_AMOUNT MAXIMUM_ORDER_VALUE
---------- ------------ -------------------
         1       910000              910000
         2       495000              910000
         3       650000              910000
         4       900000              910000
         5       150000              910000
         6       880000              910000

6 rows selected.

SQL>

6 rows selected.

SQL>
SQL> -- MAX OVER: Show the largest order amount beside each order
SQL> WITH order_totals AS (
  2      SELECT
  3          order_id,
  4          SUM(quantity * unit_price) AS total_amount
  5      FROM order_items
  6      GROUP BY order_id
  7  )
  8  SELECT
  9      order_id,
 10      total_amount,
 11      MAX(total_amount) OVER () AS maximum_order_value
 12  FROM order_totals
 13  ORDER BY order_id;

  ORDER_ID TOTAL_AMOUNT MAXIMUM_ORDER_VALUE
---------- ------------ -------------------
         1       910000              910000
         2       495000              910000
         3       650000              910000
         4       900000              910000
         5       150000              910000
         6       880000              910000

6 rows selected.

SQL>
6 rows selected.

SQL> -- LAG: Compare each order with the previous order amount
SQL> WITH order_totals AS (
  2      SELECT
  3          o.order_id,
  4          o.order_date,
  5          SUM(oi.quantity * oi.unit_price) AS total_amount
  6      FROM orders o
  7      JOIN order_items oi ON o.order_id = oi.order_id
  8      GROUP BY o.order_id, o.order_date
  9  )
 10  SELECT
 11      order_id,
 12      order_date,
 13      total_amount,
 14      LAG(total_amount) OVER (ORDER BY order_date) AS previous_order_amount
 15  FROM order_totals
 16  ORDER BY order_date;

  ORDER_ID ORDER_DAT TOTAL_AMOUNT PREVIOUS_ORDER_AMOUNT
---------- --------- ------------ ---------------------
         1 01-JUN-26       910000
         2 02-JUN-26       495000                910000
         3 03-JUN-26       650000                495000
         4 04-JUN-26       900000                650000
         5 05-JUN-26       150000                900000
         6 06-JUN-26       880000                150000

6 rows selected.

SQL>
6 rows selected.

SQL> -- NTILE: Divide customers into 4 spending groups
SQL> WITH customer_sales AS (
  2      SELECT
  3          c.customer_name,
  4          SUM(oi.quantity * oi.unit_price) AS total_spent
  5      FROM customers c
  6      JOIN orders o ON c.customer_id = o.customer_id
  7      JOIN order_items oi ON o.order_id = oi.order_id
  8      GROUP BY c.customer_name
  9  )
 10  SELECT
 11      customer_name,
 12      total_spent,
 13      NTILE(4) OVER (ORDER BY total_spent DESC) AS spending_group
 14  FROM customer_sales;

CUSTOMER_NAME                                                                                        TOTAL_SPENT SPENDING_GROUP
---------------------------------------------------------------------------------------------------- ----------- --------------
Mohamed Hassan                                                                                           1810000              1
David Mugisha                                                                                             880000              1
Jean Paul                                                                                                 650000              2
Amina Grace                                                                                               495000              3
Sarah Uwase                                                                                               150000              4

SQL>

SQL> -- CUME_DIST: Show cumulative distribution of customers by spending
SQL> WITH customer_sales AS (
  2      SELECT
  3          c.customer_name,
  4          SUM(oi.quantity * oi.unit_price) AS total_spent
  5      FROM customers c
  6      JOIN orders o ON c.customer_id = o.customer_id
  7      JOIN order_items oi ON o.order_id = oi.order_id
  8      GROUP BY c.customer_name
  9  )
 10  SELECT
 11      customer_name,
 12      total_spent,
 13      CUME_DIST() OVER (ORDER BY total_spent DESC) AS cumulative_distribution
 14  FROM customer_sales;

CUSTOMER_NAME                                                                                        TOTAL_SPENT CUMULATIVE_DISTRIBUTION
---------------------------------------------------------------------------------------------------- ----------- -----------------------
Mohamed Hassan                                                                                           1810000                      .2
David Mugisha                                                                                             880000                      .4
Jean Paul                                                                                                 650000                      .6
Amina Grace                                                                                               495000                      .8
Sarah Uwase                                                                                               150000                       1

SQL>


