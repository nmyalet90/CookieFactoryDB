-- Use the database CookieFactoryDB
USE CookieFactoryDB;
GO

USE CookieFactoryDB;
GO

/* ========== WAREHOUSE ========== */
-- Categories
INSERT INTO wh_RawMaterialCategory (category_name) VALUES
('Flour'), ('Dairy'), ('Sweeteners'), ('Fats'), ('Additives'), ('Packaging'), ('Spices/Flavor');

-- Raw Materials (15)
INSERT INTO wh_RawMaterials (material_name, category_id, unit_of_measure, current_stock, minimum_stock) VALUES
('Wheat Flour', 1, 'kg', 1200, 300),
('Wholemeal Flour', 1, 'kg', 600, 150),
('Milk Powder', 2, 'kg', 250, 80),
('Butter', 4, 'kg', 220, 60),
('Vegetable Oil', 4, 'liters', 300, 80),
('Sugar', 3, 'kg', 900, 200),
('Brown Sugar', 3, 'kg', 400, 120),
('Honey', 3, 'kg', 120, 40),
('Chocolate Chips', 5, 'kg', 180, 50),
('Baking Powder', 5, 'kg', 60, 20),
('Vanilla Extract', 7, 'liters', 20, 5),
('Cinnamon', 7, 'kg', 35, 10),
('Egg Powder', 2, 'kg', 140, 40),
('Plastic Pouch', 6, 'units', 5000, 1200),
('Paper Box (12 pcs)', 6, 'units', 1200, 300);

-- Suppliers (5)
INSERT INTO wh_Suppliers (supplier_name, phone, email, address) VALUES
('Milling Corp', '555-1010', 'sales@millingcorp.com', '123 Baker St'),
('DairyFoods Ltd', '555-2020', 'contact@dairyfoods.com', '456 Milk Ave'),
('SweetSource SA', '555-3030', 'hello@sweetsource.com', '789 Sugar Rd'),
('ChocoWorld', '555-4040', 'orders@chocoworld.com', '22 Cocoa Blvd'),
('PackRight', '555-5050', 'support@packright.com', '11 Box Lane');

-- Material-Supplier prices (20)
INSERT INTO wh_MaterialSupplier (material_id, supplier_id, unit_price) VALUES
(1,1,145.00),(2,1,160.00),
(3,2,420.00),(13,2,520.00),
(4,2,980.00),(5,2,420.00),
(6,3,310.00),(7,3,340.00),(8,3,780.00),
(9,4,1250.00),(10,3,260.00),
(11,3,2100.00),(12,3,650.00),
(14,5,12.00),(15,5,48.00),
(6,1,300.00),(2,2,170.00),
(1,3,150.00),(9,3,1200.00),(4,3,950.00);

/* ========== PRODUCTION ========== */
-- Recipes (5)
INSERT INTO prod_Recipes (recipe_name, description) VALUES
('Chocolate Chip Cookies','Classic butter cookies with chocolate chips'),
('Oatmeal Raisin Cookies','Rolled oats with cinnamon and brown sugar'),
('Sugar Cookies','Simple vanilla cookies'),
('Honey Butter Cookies','Honey-sweetened, rich butter flavor'),
('Wholemeal Digestive','High fiber, lightly sweetened');

-- Recipe Materials (each recipe’s BOM)
-- Chocolate Chip
INSERT INTO prod_RecipeMaterials (recipe_id, material_id, quantity) VALUES
(1,1,5.00),(1,6,2.00),(1,4,1.50),(1,9,1.50),(1,10,0.10),(1,11,0.05),(1,13,0.60);
-- Oatmeal Raisin (use Wholemeal Flour + Cinnamon + Brown Sugar)
INSERT INTO prod_RecipeMaterials (recipe_id, material_id, quantity) VALUES
(2,2,4.00),(2,7,1.80),(2,4,1.20),(2,12,0.08),(2,10,0.10),(2,13,0.50);
-- Sugar Cookies
INSERT INTO prod_RecipeMaterials (recipe_id, material_id, quantity) VALUES
(3,1,4.50),(3,6,2.20),(3,4,1.60),(3,10,0.08),(3,11,0.06),(3,13,0.40);
-- Honey Butter
INSERT INTO prod_RecipeMaterials (recipe_id, material_id, quantity) VALUES
(4,1,4.00),(4,8,1.50),(4,4,1.80),(4,10,0.10),(4,11,0.05),(4,13,0.40);
-- Wholemeal Digestive
INSERT INTO prod_RecipeMaterials (recipe_id, material_id, quantity) VALUES
(5,2,5.00),(5,7,1.20),(5,5,0.80),(5,10,0.12),(5,12,0.06);

-- Batches (24 across 6 months)
INSERT INTO prod_Batches (recipe_id, production_date, quantity_produced) VALUES
(1,'2025-03-05',1000),(1,'2025-03-20',1400),(1,'2025-04-10',1600),(1,'2025-05-05',1300),
(2,'2025-03-08',900),(2,'2025-04-02',1100),(2,'2025-05-18',1200),(2,'2025-06-07',1000),
(3,'2025-03-12',800),(3,'2025-04-15',1200),(3,'2025-05-22',1500),(3,'2025-06-12',1100),
(4,'2025-04-05',700),(4,'2025-05-08',900),(4,'2025-06-20',1000),(4,'2025-07-05',1100),
(5,'2025-04-18',600),(5,'2025-05-25',850),(5,'2025-06-25',900),(5,'2025-07-12',950),
(1,'2025-07-20',1500),(2,'2025-07-22',1150),(3,'2025-07-25',1400),(4,'2025-07-28',1200);

/* ========== SALES ========== */
-- Customers (12)
INSERT INTO sales_Customers (customer_name, email, phone, address) VALUES
('Customer A','a@cust.com','111-111','10 First Ave'),
('Customer B','b@cust.com','222-222','20 Second Ave'),
('Customer C','c@cust.com','333-333','30 Third Ave'),
('Customer D','d@cust.com','444-444','40 Fourth Ave'),
('Customer E','e@cust.com','555-555','50 Fifth Ave'),
('Customer F','f@cust.com','666-666','60 Sixth Ave'),
('Customer G','g@cust.com','777-777','70 Seventh Ave'),
('Customer H','h@cust.com','888-888','80 Eighth Ave'),
('Customer I','i@cust.com','999-999','90 Ninth Ave'),
('Customer J','j@cust.com','000-000','100 Tenth Ave'),
('Customer K','k@cust.com','101-010','110 Eleventh Ave'),
('Customer L','l@cust.com','202-020','120 Twelfth Ave');

-- Orders (30)
INSERT INTO sales_Orders (customer_id, order_date, status) VALUES
(1,'2025-03-10','Delivered'),(2,'2025-03-15','Delivered'),(3,'2025-03-22','Delivered'),
(4,'2025-04-02','Delivered'),(5,'2025-04-07','Delivered'),(6,'2025-04-14','Delivered'),
(7,'2025-04-20','Delivered'),(8,'2025-04-25','Delivered'),(9,'2025-05-01','Delivered'),
(10,'2025-05-05','Delivered'),(11,'2025-05-12','Delivered'),(12,'2025-05-18','Delivered'),
(1,'2025-05-25','Delivered'),(3,'2025-06-01','Delivered'),(5,'2025-06-06','Delivered'),
(7,'2025-06-12','Delivered'),(9,'2025-06-19','Delivered'),(11,'2025-06-24','Delivered'),
(2,'2025-07-01','Delivered'),(4,'2025-07-04','Delivered'),(6,'2025-07-09','Delivered'),
(8,'2025-07-14','Delivered'),(10,'2025-07-18','Delivered'),(12,'2025-07-21','Delivered'),
(2,'2025-07-25','Delivered'),(5,'2025-07-27','Delivered'),(7,'2025-07-28','Delivered'),
(9,'2025-07-29','Delivered'),(11,'2025-07-30','Delivered'),(3,'2025-07-31','Delivered');

-- Order Details (≈60 lines; prices are per case)
INSERT INTO sales_OrderDetails (order_id, recipe_id, quantity, price) VALUES
(1,1,40,12.00),(1,3,20,10.00),
(2,2,25,11.00),(2,1,15,12.00),
(3,3,30,10.00),
(4,1,35,12.00),(4,4,15,13.00),
(5,2,20,11.00),(5,5,10,12.00),
(6,3,25,10.00),(6,1,10,12.00),
(7,4,30,13.00),
(8,5,18,12.00),(8,2,12,11.00),
(9,1,28,12.00),
(10,3,24,10.00),(10,2,12,11.00),
(11,5,16,12.00),(11,4,10,13.00),
(12,2,22,11.00),
(13,1,26,12.00),(13,3,12,10.00),
(14,2,20,11.00),
(15,4,18,13.00),(15,5,12,12.00),
(16,3,28,10.00),
(17,1,22,12.00),(17,2,10,11.00),
(18,5,20,12.00),
(19,1,30,12.00),(19,3,15,10.00),
(20,4,24,13.00),
(21,2,26,11.00),
(22,5,22,12.00),
(23,3,30,10.00),
(24,1,20,12.00),(24,4,12,13.00),
(25,2,24,11.00),
(26,5,20,12.00),(26,3,10,10.00),
(27,4,26,13.00),
(28,1,22,12.00),
(29,2,18,11.00),(29,5,10,12.00),
(30,3,26,10.00),(30,1,12,12.00);

/* ========== LOGISTICS ========== */
-- Warehouses (3)
INSERT INTO log_Warehouses (warehouse_name, location) VALUES
('Main DC','Downtown'),
('North Hub','Northside'),
('South Hub','Southside');

-- Shipments (map most orders to a warehouse + date near order)
INSERT INTO log_Shipments (order_id, warehouse_id, shipment_date, status) VALUES
(1,1,'2025-03-11','Delivered'),
(2,1,'2025-03-16','Delivered'),
(3,2,'2025-03-23','Delivered'),
(4,1,'2025-04-03','Delivered'),
(5,3,'2025-04-08','Delivered'),
(6,1,'2025-04-15','Delivered'),
(7,2,'2025-04-21','Delivered'),
(8,3,'2025-04-26','Delivered'),
(9,1,'2025-05-02','Delivered'),
(10,2,'2025-05-06','Delivered'),
(11,3,'2025-05-13','Delivered'),
(12,1,'2025-05-19','Delivered'),
(13,2,'2025-05-26','Delivered'),
(14,1,'2025-06-02','Delivered'),
(15,3,'2025-06-07','Delivered'),
(16,1,'2025-06-13','Delivered'),
(17,2,'2025-06-20','Delivered'),
(18,3,'2025-06-25','Delivered'),
(19,1,'2025-07-02','Delivered'),
(20,2,'2025-07-05','Delivered'),
(21,3,'2025-07-10','Delivered'),
(22,1,'2025-07-15','Delivered'),
(23,2,'2025-07-19','Delivered'),
(24,3,'2025-07-22','Delivered'),
(25,1,'2025-07-26','Delivered'),
(26,2,'2025-07-28','Delivered'),
(27,3,'2025-07-29','Delivered'),
(28,1,'2025-07-30','Delivered'),
(29,2,'2025-07-31','Delivered'),
(30,3,'2025-08-01','Delivered');


