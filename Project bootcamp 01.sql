-- NOMOR 1
SELECT
 NAME,
 CATEGORY,
 DEPARTMENT,
 BRAND,
 RETAIL_PRICE
FROM bigquery-public-data.thelook_ecommerce.products
LIMIT 20;

-- NOMOR 2
SELECT
 NAME,
 CATEGORY,
 BRAND,
 RETAIL_PRICE
FROM bigquery-public-data.thelook_ecommerce.products
WHERE RETAIL_PRICE > 100
ORDER BY retail_price desc;

-- NOMOR 3
SELECT
  CATEGORY,
  COUNT(*) AS total_produk
FROM bigquery-public-data.thelook_ecommerce.products
GROUP BY CATEGORY
ORDER BY total_produk DESC;

-- NOMOR 4
SELECT
 o.order_id,
 o.status,
 o.created_at,
 u.first_name,
 u.last_name
FROM bigquery-public-data.thelook_ecommerce.orders o 
INNER JOIN bigquery-public-data.thelook_ecommerce.users u ON o.user_id = u.id;

-- NOMOR 5
SELECT
 p.category,
 sum(oi.sale_price) as total_penjualan
FROM bigquery-public-data.thelook_ecommerce.order_items as oi
JOIN bigquery-public-data.thelook_ecommerce.products as p
ON oi.product_id = p.id
GROUP BY 1
ORDER BY total_penjualan desc;




-- INSIGHT 
-- ketegori intimates ini menjadi kategori dengan produk paling banyak tapi untuk penjualannya masih belum optimal, ini perlu di evaluasi apakah marketingnya berjalan dengan baik atau tidak. 
--Kategori Outerwear & Coats menjadi kategori dengan produk yg relatif lebih sedikit tapi kontribusi untuk penjualannya sudah optimal dan ini berpotensi menjadi bisnis utama dalam perusahaan ini lalu apakah ini perlu di tambahkan variasi produknya lebih banyak atau tetap di pertahankan seperti ini untuk variasi produknya.
--Kategori Clothing Sets menjadi kategori dengan kontribusi penjualan paling rendah, untuk kategori ini perlu ditelusuri lebih jauh apakah produk nya memang tidak menarik atau marketingnya yg belum berjalan dengan baik. Jika marketingnya sudah berjalan dengan baik berarti untuk variasi produknya bisa dibuat lebih menarik lagi supaya bisa berkontribusi lebih untuk penjualannya.


