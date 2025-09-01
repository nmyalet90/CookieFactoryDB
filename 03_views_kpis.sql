USE CookieFactoryDB;
GO

/* ============================================================
   KPI VIEWS FOR EXCEL
   Assumptions:
     - BOM quantities in prod_RecipeMaterials are per 1000 cookies.
     - On-time if DATEDIFF(day, order_date, shipment_date) <= 3.
   Edit the constants by changing the numeric literals in the views.
============================================================ */

/* =============== WAREHOUSE ================= */

/* Materials below minimum stock */
CREATE OR ALTER VIEW vwh_LowStock AS
SELECT
    m.material_id,
    m.material_name,
    c.category_name,
    m.current_stock,
    m.minimum_stock,
    (m.minimum_stock - m.current_stock) AS shortage
FROM wh_RawMaterials m
JOIN wh_RawMaterialCategory c ON c.category_id = m.category_id
WHERE m.current_stock < m.minimum_stock;
GO

/* Average price per material (helper) */
CREATE OR ALTER VIEW vwh_AvgPrice AS
SELECT
    ms.material_id,
    AVG(ms.unit_price) AS avg_unit_price
FROM wh_MaterialSupplier ms
GROUP BY ms.material_id;
GO

/* Stock value by material (uses average supplier price if present) */
CREATE OR ALTER VIEW vwh_StockValueByMaterial AS
SELECT
    m.material_id,
    m.material_name,
    c.category_name,
    m.current_stock,
    ISNULL(p.avg_unit_price, 0) AS avg_unit_price,
    CAST(m.current_stock * ISNULL(p.avg_unit_price, 0) AS DECIMAL(18,2)) AS stock_value
FROM wh_RawMaterials m
JOIN wh_RawMaterialCategory c ON c.category_id = m.category_id
LEFT JOIN vwh_AvgPrice p ON p.material_id = m.material_id;
GO

/* Stock value by category */
CREATE OR ALTER VIEW vwh_StockValueByCategory AS
SELECT
    category_name,
    CAST(SUM(stock_value) AS DECIMAL(18,2)) AS total_stock_value
FROM vwh_StockValueByMaterial
GROUP BY category_name;
GO

/* =============== PRODUCTION ================= */

/* Batches per month */
CREATE OR ALTER VIEW vprod_BatchesByMonth AS
SELECT
    FORMAT(b.production_date, 'yyyy-MM') AS year_month,
    COUNT(*) AS batches_count,
    SUM(b.quantity_produced) AS cookies_produced
FROM prod_Batches b
GROUP BY FORMAT(b.production_date, 'yyyy-MM');
GO

/* Production by recipe (total cookies) */
CREATE OR ALTER VIEW vprod_ProductionByRecipe AS
SELECT
    r.recipe_id,
    r.recipe_name,
    SUM(b.quantity_produced) AS cookies_produced
FROM prod_Recipes r
LEFT JOIN prod_Batches b ON b.recipe_id = r.recipe_id
GROUP BY r.recipe_id, r.recipe_name;
GO

/* Material usage by month (BOM is per 1000 cookies) */
CREATE OR ALTER VIEW vprod_MaterialUsageByMonth AS
SELECT
    FORMAT(b.production_date, 'yyyy-MM') AS year_month,
    rm.material_id,
    m.material_name,
    SUM( (b.quantity_produced / 1000.0) * rm.quantity ) AS material_qty_used
FROM prod_Batches b
JOIN prod_RecipeMaterials rm ON rm.recipe_id = b.recipe_id
JOIN wh_RawMaterials m ON m.material_id = rm.material_id
GROUP BY FORMAT(b.production_date, 'yyyy-MM'), rm.material_id, m.material_name;
GO

/* =============== SALES ================= */

/* Revenue by recipe per month */
CREATE OR ALTER VIEW vsales_RevenueByRecipeMonth AS
SELECT
    FORMAT(o.order_date, 'yyyy-MM') AS year_month,
    r.recipe_id,
    r.recipe_name,
    SUM(od.quantity * od.price) AS revenue
FROM sales_Orders o
JOIN sales_OrderDetails od ON od.order_id = o.order_id
JOIN prod_Recipes r ON r.recipe_id = od.recipe_id
GROUP BY FORMAT(o.order_date, 'yyyy-MM'), r.recipe_id, r.recipe_name;
GO

/* Top customers by revenue */
CREATE OR ALTER VIEW vsales_TopCustomers AS
SELECT
    c.customer_id,
    c.customer_name,
    CAST(SUM(od.quantity * od.price) AS DECIMAL(18,2)) AS revenue
FROM sales_Customers c
JOIN sales_Orders o ON o.customer_id = c.customer_id
JOIN sales_OrderDetails od ON od.order_id = o.order_id
GROUP BY c.customer_id, c.customer_name;
GO

/* Orders per month with revenue */
CREATE OR ALTER VIEW vsales_OrdersByMonth AS
SELECT
    FORMAT(o.order_date, 'yyyy-MM') AS year_month,
    COUNT(DISTINCT o.order_id) AS orders_count,
    CAST(SUM(od.quantity * od.price) AS DECIMAL(18,2)) AS revenue
FROM sales_Orders o
JOIN sales_OrderDetails od ON od.order_id = o.order_id
GROUP BY FORMAT(o.order_date, 'yyyy-MM');
GO

/* =============== LOGISTICS ================= */

/* Shipments per warehouse */
CREATE OR ALTER VIEW vlog_ShipmentsPerWarehouse AS
SELECT
    w.warehouse_id,
    w.warehouse_name,
    COUNT(s.shipment_id) AS shipments_count
FROM log_Warehouses w
LEFT JOIN log_Shipments s ON s.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name;
GO

/* Shipping delay (days) per shipment and averages */
CREATE OR ALTER VIEW vlog_ShippingDelayPerShipment AS
SELECT
    s.shipment_id,
    s.order_id,
    s.warehouse_id,
    DATEDIFF(day, o.order_date, s.shipment_date) AS delay_days
FROM log_Shipments s
JOIN sales_Orders o ON o.order_id = s.order_id;
GO

CREATE OR ALTER VIEW vlog_AvgShippingDelay AS
SELECT
    AVG(CAST(delay_days AS DECIMAL(10,2))) AS avg_delay_days
FROM vlog_ShippingDelayPerShipment;
GO

/* On-time delivery rate (<= 3 days) */
CREATE OR ALTER VIEW vlog_OnTimeDeliveryRate AS
SELECT
    CAST(100.0 * SUM(CASE WHEN delay_days <= 3 THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0) AS DECIMAL(5,2)) AS on_time_pct
FROM vlog_ShippingDelayPerShipment;
GO

/* =============== SUMMARY (one row with key KPIs) =============== */
CREATE OR ALTER VIEW vdash_Summary AS
WITH revenue_total AS (
    SELECT CAST(SUM(od.quantity * od.price) AS DECIMAL(18,2)) AS total_revenue
    FROM sales_Orders o
    JOIN sales_OrderDetails od ON od.order_id = o.order_id
),
prod_total AS (
    SELECT SUM(quantity_produced) AS total_cookies
    FROM prod_Batches
),
low_stock AS (
    SELECT COUNT(*) AS items_below_min
    FROM vwh_LowStock
),
stock_value AS (
    SELECT CAST(SUM(stock_value) AS DECIMAL(18,2)) AS total_stock_value
    FROM vwh_StockValueByMaterial
),
on_time AS (
    SELECT on_time_pct FROM vlog_OnTimeDeliveryRate
)
SELECT
    (SELECT total_stock_value FROM stock_value)     AS total_stock_value,
    (SELECT items_below_min FROM low_stock)        AS materials_below_min,
    (SELECT total_cookies FROM prod_total)         AS total_cookies_produced,
    (SELECT total_revenue FROM revenue_total)      AS total_revenue,
    (SELECT on_time_pct FROM on_time)              AS on_time_delivery_pct;
GO
