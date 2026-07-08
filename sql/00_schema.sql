
CREATE TABLE sales (
 row_id INTEGER PRIMARY KEY, order_id TEXT, order_date TEXT, ship_date TEXT, ship_days INTEGER,
 ship_mode TEXT, customer_id TEXT, customer_name TEXT, segment TEXT, country TEXT, city TEXT,
 state TEXT, region TEXT, product_id TEXT, category TEXT, sub_category TEXT, product_name TEXT,
 sales REAL, quantity INTEGER, discount REAL, profit REAL, unit_price REAL
);
CREATE INDEX idx_sales_order_date ON sales(order_date);
CREATE INDEX idx_sales_category ON sales(category, sub_category);
CREATE INDEX idx_sales_region ON sales(region);
