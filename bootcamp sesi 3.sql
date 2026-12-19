-- count
SELECT 
 count(*) AS total_order,

 COUNT(DISTINCT order_id) AS total_order2,
 
 sum (num_of_item) as total_item

from bigquery-public-data.thelook_ecommerce.orders

where created_at between '2025-01-01' and '2025-12-31';


--group by
SELECT
  gender,

  status,

  COUNT(DISTINCT order_id) AS total_order,

  SUM(num_of_item) AS total_item

FROM `bigquery-public-data.thelook_ecommerce.orders`

WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1,2
ORDER BY 1 desc;

--WHERE -> GROUP BY -> ORDER BY -> LIMIT

-- mau ambil total order > 5000

SELECT

  status,

  SUM(num_of_item) AS total_item

FROM `bigquery-public-data.thelook_ecommerce.orders`

WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'

GROUP BY 1

HAVING SUM(num_of_item)>5000;

--AVERAGE 
SELECT

  status,

  gender,

  ROUND(AVG(num_of_item),2) AS avg_total_item,

  AVG(ROUND(num_of_item,2)) AS rata2_total_item,

  user_id

FROM `bigquery-public-data.thelook_ecommerce.orders`

WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'

GROUP BY 1,2,5;


-- keluarin status, gender, total_item, rata-rata_item, nilai minimum item, dan nilai maksimum item dalam 1 query
SELECT

  status,

  gender,

  sum(num_of_item) as total_item,

  avg(num_of_item) as rata_rata,

  Min(num_of_item) AS min_item,

  MAX(num_of_item) as max_item

FROM `bigquery-public-data.thelook_ecommerce.orders`

WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'

GROUP BY 1,2

HAVING total_item>1000

ORDER BY 1,2;


--Berapa jumlah order dengan status Shipped? (Tabel: orders)
SELECT

  status,
  COUNT(DISTINCT order_id) as total_order,
  SUM(num_of_item) AS total_item

FROM `bigquery-public-data.thelook_ecommerce.orders`

WHERE status = 'Shipped'

GROUP BY 1;

select
category,

round(avg(cost),2) as avg_cost,

round(avg(retail_price),2) as avg_retail_price

FROM `bigquery-public-data.thelook_ecommerce.products`

where lower(category) in ('accessories','jeans')

group by 1;


