-- Use the database
USE CookieFactoryDB;
GO

-- 1. All warehouses
SELECT warehouse_id, warehouse_name, location
FROM log_Warehouses;

-- 2. Shipments with order and status
SELECT s.shipment_id, o.order_id, w.warehouse_name, s.shipment_date, s.status
FROM log_Shipments s
JOIN sales_Orders o ON o.order_id = s.order_id
JOIN log_Warehouses w ON w.warehouse_id = s.warehouse_id;

-- 3. On-time delivery rate (<= 3 days delay)
SELECT CAST(100.0 * SUM(CASE WHEN DATEDIFF(day, o.order_date, s.shipment_date) <= 3 THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS on_time_pct
FROM log_Shipments s
JOIN sales_Orders o ON o.order_id = s.order_id;