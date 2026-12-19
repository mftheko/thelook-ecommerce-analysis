-- query 1

SELECT *
FROM bigquery-public-data.thelook_ecommerce.users
LIMIT 20;

-- query2

SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

-- query3
SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
ORDER BY created_at DESC
LIMIT 10;

-- query 4
SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
where LOWER(status) = 'complete'
ORDER BY created_at DESC
LIMIT 10;

-- query 5
SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
where LOWER(status) = 'complete'
and num_of_item >1
ORDER BY created_at DESC
LIMIT 10;

--query 6 latihan 1
SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
where LOWER(status) != 'complete' 
ORDER BY created_at DESC
LIMIT 10;

SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
where LOWER(status) in ('complete', 'returned', 'shipped') 
ORDER BY created_at DESC
LIMIT 10;

SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
where LOWER(status) = 'returned' or status = 'shipped'
ORDER BY created_at DESC;

-- latihan 2 
SELECT
  order_id,
  status,
  created_at,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
where LOWER(status) = 'complete' and num_of_item > 2
LIMIT 10;

-- latihan 3
SELECT
  order_id,
  status,
  created_at,
FROM bigquery-public-data.thelook_ecommerce.orders
where created_at >= '2025-01-01' and created_at <= '2025-12-31' and status = 'Complete'
limit 10;

SELECT
  order_id,
  status,
  created_at,
FROM bigquery-public-data.thelook_ecommerce.orders
where created_at >= '2025-01-01' and created_at < '2026-01-01' and status = 'Complete'
limit 10;

SELECT
  order_id,
  status,
  created_at,
FROM bigquery-public-data.thelook_ecommerce.orders
where created_at between '2025-01-01' and '2025-12-31' and status = 'Complete'
limit 10;
