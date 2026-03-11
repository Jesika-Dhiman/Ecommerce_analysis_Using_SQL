USE Ecommerce;
-- TOTAL REVENUE GENERATED 
SELECT SUM(amount)AS TOTAL_REVENUE FROM payments;

-- DELIVERED ORDERS WITH CUSTOMER NAME
SELECT customers.name, customers.city, orders.order_status
FROM customers
JOIN orders
ON customers.customer_id=orders.customer_id
WHERE orders.order_status='Delivered';

-- PENDING ORDERS WITH CUSTOMER NAME
SELECT customers.name, customers.city, orders.order_status
FROM customers
JOIN orders
ON customers.customer_id=orders.customer_id
WHERE orders.order_status='pending';

-- CANCELLED ORDERS WITH CUSTOMER NAME
SELECT customers.name, customers.city, orders.order_status
FROM customers
JOIN orders
ON customers.customer_id=orders.customer_id
WHERE orders.order_status='Cancelled';

-- WHICH PAYMENTS METHOD IS USED THE MOST
SELECT payment_mode,count(*)AS payment_mode_count FROM payments
GROUP BY payment_mode
ORDER BY payment_mode_count DESC
LIMIT 1;

-- WHICH CITY HAS THE MOST CUSTOMERS
SELECT  city,COUNT(*)AS city_count FROM customers
GROUP BY city
ORDER BY city_count DESC
LIMIT 1;

--  REVENUE BY PRODUCT
SELECT products.product_name,SUM(order_items.quantity*products.price)AS total_revenue_by_product
FROM order_items
JOIN products ON  order_items.product_id=products.product_id
JOIN orders ON orders.order_id=order_items.order_id
WHERE orders.order_status='Delivered'
GROUP BY products.product_name
ORDER BY total_revenue_by_product DESC;

-- TOP CUSTOMER BY SPEND
SELECT  customers.name ,SUM(payments.amount) AS total_spend
FROM customers
JOIN orders ON orders.customer_id=customers.customer_id
JOIN payments ON payments.order_id=orders.order_id
GROUP BY customers.name
ORDER BY total_spend DESC;

-- BEST SELLING PRODUCTS
SELECT products.product_name ,SUM( order_items.quantity) AS TOTAL_PRODUCT_COUNT
FROM products
JOIN order_items ON order_items.product_id=products.product_id
GROUP BY products.product_name
ORDER BY TOTAL_PRODUCT_COUNT DESC;










