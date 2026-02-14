-- Total Unit Terjual
SELECT 
    COUNT(*) AS total_units
FROM
    vehicle_data;

-- Total & rata-rata selling price
SELECT 
    SUM(sellingprice) AS total_sales,
    AVG(sellingprice) AS avg_price
FROM
    vehicle_data;

-- Total sales per brand (make)
SELECT 
    make, SUM(sellingprice) AS total_sales
FROM
    vehicle_data
GROUP BY make
ORDER BY total_sales DESC;

-- Penjualan per state
SELECT 
    state, COUNT(*) AS total_units
FROM
    vehicle_data
GROUP BY state
ORDER BY total_units DESC;

-- Rata-rata harga per brand
SELECT 
    make, AVG(sellingprice) AS avg_price
FROM
    vehicle_data
GROUP BY make
ORDER BY avg_price DESC;

-- Tren penjualan bulanan
SELECT 
    DATE_FORMAT(STR_TO_DATE(saledate, '%a %b %d %Y %H:%i:%s'),
            '%Y-%m') AS month,
    COUNT(*) AS units_sold
FROM
    vehicle_data
WHERE
    saledate IS NOT NULL
GROUP BY month
ORDER BY month;


-- Model terlaris
SELECT 
    model, COUNT(*) AS total_units
FROM
    vehicle_data
GROUP BY model
ORDER BY total_units DESC
LIMIT 10;

-- Revenue per model
SELECT 
    model, SUM(sellingprice) AS total_sales
FROM
    vehicle_data
GROUP BY model
ORDER BY total_sales DESC
LIMIT 10;

-- Selling price vs MMR (gap rata-rata)
SELECT 
    make, AVG(sellingprice - mmr) AS avg_price_gap
FROM
    vehicle_data
WHERE
    mmr IS NOT NULL
GROUP BY make
ORDER BY avg_price_gap DESC;

-- Transmission preference
SELECT 
    transmission, COUNT(*) AS total_units
FROM
    vehicle_data
GROUP BY transmission;

-- Brand contribution (Pareto)
WITH brand_sales AS (
    SELECT make, SUM(sellingprice) AS total_sales
    FROM vehicle_data
    GROUP BY make
),
total AS (
    SELECT SUM(total_sales) AS grand_total FROM brand_sales
)
SELECT 
    b.make,
    b.total_sales,
    ROUND(b.total_sales / t.grand_total * 100, 2) AS contribution_pct
FROM brand_sales b, total t
ORDER BY contribution_pct DESC;

-- Model over/under priced (vs MMR)
SELECT 
    model, AVG(sellingprice - mmr) AS avg_price_gap
FROM
    vehicle_data
WHERE
    mmr IS NOT NULL
GROUP BY model
HAVING COUNT(*) > 100
ORDER BY avg_price_gap DESC;

-- Ranking brand berdasarkan revenue
SELECT 
    make,
    SUM(sellingprice) AS total_sales,
    RANK() OVER (ORDER BY SUM(sellingprice) DESC) AS sales_rank
FROM vehicle_data
GROUP BY make;

-- State dengan rata-rata harga tertinggi
SELECT 
    state, AVG(sellingprice) AS avg_price
FROM
    vehicle_data
GROUP BY state
ORDER BY avg_price DESC;

-- Odometer vs harga (segment sederhana)
SELECT 
    CASE
        WHEN odometer < 50000 THEN 'Low Mileage'
        WHEN odometer BETWEEN 50000 AND 100000 THEN 'Medium Mileage'
        ELSE 'High Mileage'
    END AS mileage_group,
    AVG(sellingprice) AS avg_price
FROM
    vehicle_data
WHERE
    odometer IS NOT NULL
GROUP BY mileage_group;


