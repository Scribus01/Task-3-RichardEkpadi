CREATE TABLE orders (
     orderID TEXT,
	 Duplicate_check TEXT,
	 date DATE,
	 date_month TEXT,
	 customerid TEXT,
	 product TEXT,
	 quantity TEXT,
	 unit_price NUMERIC,
	 shiping_address TEXT,
	 payment_method TEXT,
	 order_status TEXT,
	 tracking_number TEXT,
	 items_in_cart INT,
	 coupon_code TEXT,
	 coupon_code_clean TEXT,
	 referral_source TEXT,
	 total_price NUMERIC
);

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT SUM(total_price) AS total_revenue
FROM orders;

SELECT AVG(total_price) AS average_order_value
FROM orders;

SELECT COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status = 'Cancelled';

SELECT COUNT(*) AS cancelled_orders
FROM orders
WHERE Lower(TRIM(order_status)) = 'cancelled';

SELECT product, SUM(total_price) AS revenue
FROM orders
GROUP BY product 
ORDER BY revenue DESC;

SELECT payment_method, COUNT(*) AS
total_orders
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;

SELECT referral_source, COUNT(*) AS 
total_orders
FROM orders
GROUP BY referral_source
ORDER BY total_orders DESC;

SELECT referral_source, COUNT(*) AS 
total_orders
FROM orders
GROUP BY referral_source
ORDER BY total_orders DESC;

