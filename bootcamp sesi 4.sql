SELECT
 order_id,
 status,
 num_of_item
 FROM bigquery-public-data.thelook_ecommerce.orders
 WHERE LOWER(status) != 'complete';

 select 
  status,
  count(*) as total_orders,
  sum(num_of_item) as total_items
 FROM bigquery-public-data.thelook_ecommerce.orders
 GROUP BY 1
 HAVING sum (num_of_item) > 50000
 ORDER BY TOTAL_ORDERS DESC;

 select 
  status,
  count(*) as total_orders,
  sum(num_of_item) as total_items
 FROM bigquery-public-data.thelook_ecommerce.orders
 where status != 'Complete'
 GROUP BY 1
 HAVING sum (num_of_item) > 20000
 ORDER BY TOTAL_ORDERS DESC;

 select 
  status,
  count(*) as total_orders,
  sum(num_of_item) as total_items
 FROM bigquery-public-data.thelook_ecommerce.orders
 where created_at BETWEEN '2026-01-01' AND '2027-01-01'
 GROUP BY 1
 HAVING sum (num_of_item) > 15000
 ORDER BY TOTAL_items DESC;

  select 
  distinct
  status,
  gender,
 FROM bigquery-public-data.thelook_ecommerce.orders
 where lower(status) in ('complete','cancelled') and lower(gender) not in ('f');

SELECT
 order_id,
 created_at,
 num_of_item
 FROM bigquery-public-data.thelook_ecommerce.orders
WHERE num_of_item BETWEEN 1 AND 2;

SELECT
 order_id,
 created_at,
 num_of_item
 FROM bigquery-public-data.thelook_ecommerce.orders
WHERE num_of_item NOT BETWEEN 2 AND 4;

SELECT
id,
name
FROM bigquery-public-data.thelook_ecommerce.products
WHERE LOWER(name) LIKE'%top%';

SELECT
id,
name
FROM bigquery-public-data.thelook_ecommerce.products
WHERE LOWER(name) LIKE'%shirt%';


SELECT
 order_id,
 shipped_at
 FROM bigquery-public-data.thelook_ecommerce.orders
 WHERE shipped_at is null;

SELECT
 order_id,
 shipped_at
 FROM bigquery-public-data.thelook_ecommerce.orders
 WHERE shipped_at is null;

 SELECT
 order_id,
 shipped_at
 FROM bigquery-public-data.thelook_ecommerce.orders
 WHERE shipped_at is not null;


 SELECT
  order_id,
  status,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status = 'Complete' AND num_of_item > 3;

 SELECT
  order_id,
  status,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status = 'Cancelled' OR status = 'Returned';

 SELECT
  order_id,
  status,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE NOT LOWER(status) = 'complete';


 SELECT
  order_id,
  status,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE LOWER(status) NOT IN ('complete','shipped');

--latihan 1

 SELECT
  order_id,
  status,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status = 'Complete' OR status = 'Shipped';

--latihan 2
 SELECT
  order_id,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at BETWEEN '2026-01-01'AND '2026-01-31';

-- latihan 3
 select 
  status,
  count(*) as total_orders,
 FROM bigquery-public-data.thelook_ecommerce.orders
 where status in ('Complete','Shipped','Processing','Cancelled','Returned')
 GROUP BY 1
 HAVING sum (num_of_item) > 1000
 ORDER BY TOTAL_ORDERS DESC;

-- latihan 4
SELECT
 status,
 shipped_at
 FROM bigquery-public-data.thelook_ecommerce.orders
 where shipped_at is null;

--latihan 5
SELECT
 status,
 num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE num_of_item > 3 AND status != 'Cancelled';
