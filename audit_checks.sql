-- Data quality checks on retail_orders and customers tables

-- 1. Check rows with missing customer_id or order_date
SELECT *
FROM retail_orders
WHERE customer_id IS NULL 
   OR customer_id = ''
   OR order_date IS NULL
   OR order_date = '';

-- 2. Find duplicate order IDs
SELECT order_id, COUNT(*) AS cnt
FROM retail_orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 3. Find duplicate customer accounts using the same email
SELECT email, COUNT(DISTINCT customer_id) AS account_count
FROM customers
GROUP BY email
HAVING COUNT(DISTINCT customer_id) > 1;

-- 4. Check if billed_amount matches (quantity * unit_price) - discount_amount
SELECT 
    order_id,
    quantity,
    unit_price,
    discount_amount,
    billed_amount,
    (quantity * unit_price) - discount_amount AS calc_total
FROM retail_orders
WHERE ROUND(billed_amount, 2) <> ROUND((quantity * unit_price) - discount_amount, 2);

-- 5. Orders linked to inactive or suspended users
SELECT 
    o.order_id,
    o.customer_id,
    o.order_date,
    c.account_status
FROM retail_orders o
JOIN customers c 
    ON o.customer_id = c.customer_id
WHERE c.account_status <> 'Active';

-- 6. Discounts over 30% (max allowed limit)
SELECT 
    order_id,
    quantity,
    unit_price,
    discount_amount,
    ROUND((discount_amount / (quantity * unit_price)) * 100, 1) AS discount_pct
FROM retail_orders
WHERE discount_amount > (quantity * unit_price) * 0.30;
