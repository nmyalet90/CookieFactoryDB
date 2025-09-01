-- Use the database
USE CookieFactoryDB;
GO

-- 1. List all raw materials with current stock and minimum stock
SELECT material_name, current_stock, minimum_stock
FROM wh_RawMaterials;

-- 2. Show raw materials below minimum stock
SELECT material_name, current_stock, minimum_stock
FROM wh_RawMaterials
WHERE current_stock < minimum_stock;

-- 3. Stock value by category
SELECT category_name, SUM(current_stock * ISNULL(p.avg_unit_price,0)) AS stock_value
FROM wh_RawMaterials m
JOIN wh_RawMaterialCategory c ON m.category_id = c.category_id
LEFT JOIN vwh_AvgPrice p ON p.material_id = m.material_id
GROUP BY category_name;
