#Combine Prior + Train####################################################

DROP TABLE IF EXISTS order_products_all;

CREATE TABLE order_products_all AS
SELECT 
    order_id,
    product_id,
    add_to_cart_order,
    reordered,
    'prior' AS source
FROM order_products_prior

UNION ALL

SELECT 
    order_id,
    product_id,
    add_to_cart_order,
    reordered,
    'train' AS source
FROM order_products_train;

# Create Fact Table ################################################################

DROP TABLE IF EXISTS fact_order_products;

CREATE TABLE fact_order_products AS
SELECT
    op.order_id,
    op.product_id,
    o.user_id,
    o.order_number,
    o.order_dow,
    o.order_hour_of_day,
    o.days_since_prior_order,
    op.add_to_cart_order,
    op.reordered,
    op.source
FROM order_products_all op
JOIN orders o
    ON op.order_id = o.order_id;
    
# create dim_product  #####################################################

CREATE TABLE dim_product AS
SELECT
    p.product_id,
    p.product_name,
    a.aisle,
    d.department
FROM products p
JOIN aisles a ON p.aisle_id = a.aisle_id
JOIN departments d ON p.department_id = d.department_id;

# create dim_customer #####################################################

CREATE TABLE dim_customer AS
SELECT
    user_id,
    MIN(order_number) AS first_order_number,
    COUNT(DISTINCT order_id) AS total_orders,
    AVG(days_since_prior_order) AS avg_days_between_orders
FROM orders
GROUP BY user_id;

# create dim_date  #######################################################

