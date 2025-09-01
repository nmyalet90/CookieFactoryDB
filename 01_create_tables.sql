-- Create the main database
CREATE DATABASE CookieFactoryDB;
GO

-- Use the database
USE CookieFactoryDB;
GO

/* ========================
   WAREHOUSE MODULE
   (raw materials, suppliers, stock)
   Prefix: wh_
======================== */

CREATE TABLE wh_RawMaterialCategory (
    category_id INT PRIMARY KEY IDENTITY(1,1),
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE wh_RawMaterials (
    material_id INT PRIMARY KEY IDENTITY(1,1),
    material_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    unit_of_measure VARCHAR(50) NOT NULL, -- e.g. kg, liters, units
    current_stock DECIMAL(10,2) NOT NULL DEFAULT 0,
    minimum_stock DECIMAL(10,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES wh_RawMaterialCategory(category_id)
);

CREATE TABLE wh_Suppliers (
    supplier_id INT PRIMARY KEY IDENTITY(1,1),
    supplier_name VARCHAR(150) NOT NULL,
    phone VARCHAR(50),
    email VARCHAR(100),
    address VARCHAR(200)
);

CREATE TABLE wh_MaterialSupplier (
    material_id INT,
    supplier_id INT,
    unit_price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (material_id, supplier_id),
    FOREIGN KEY (material_id) REFERENCES wh_RawMaterials(material_id),
    FOREIGN KEY (supplier_id) REFERENCES wh_Suppliers(supplier_id)
);

------------------------------------------------------------

/* ========================
   PRODUCTION MODULE
   (recipes, batches, employees)
   Prefix: prod_
======================== */

CREATE TABLE prod_Recipes (
    recipe_id INT PRIMARY KEY IDENTITY(1,1),
    recipe_name VARCHAR(100) NOT NULL,
    description VARCHAR(300)
);

CREATE TABLE prod_RecipeMaterials (
    recipe_id INT,
    material_id INT,
    quantity DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (recipe_id, material_id),
    FOREIGN KEY (recipe_id) REFERENCES prod_Recipes(recipe_id),
    FOREIGN KEY (material_id) REFERENCES wh_RawMaterials(material_id)
);

CREATE TABLE prod_Batches (
    batch_id INT PRIMARY KEY IDENTITY(1,1),
    recipe_id INT NOT NULL,
    production_date DATE NOT NULL,
    quantity_produced INT NOT NULL,
    FOREIGN KEY (recipe_id) REFERENCES prod_Recipes(recipe_id)
);

------------------------------------------------------------

/* ========================
   SALES MODULE
   (customers, orders, invoices)
   Prefix: sales_
======================== */

CREATE TABLE sales_Customers (
    customer_id INT PRIMARY KEY IDENTITY(1,1),
    customer_name VARCHAR(150) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(50),
    address VARCHAR(200)
);

CREATE TABLE sales_Orders (
    order_id INT PRIMARY KEY IDENTITY(1,1),
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES sales_Customers(customer_id)
);

CREATE TABLE sales_OrderDetails (
    order_id INT,
    recipe_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (order_id, recipe_id),
    FOREIGN KEY (order_id) REFERENCES sales_Orders(order_id),
    FOREIGN KEY (recipe_id) REFERENCES prod_Recipes(recipe_id)
);

------------------------------------------------------------

/* ========================
   LOGISTICS MODULE
   (shipments, routes, warehouses)
   Prefix: log_
======================== */

CREATE TABLE log_Warehouses (
    warehouse_id INT PRIMARY KEY IDENTITY(1,1),
    warehouse_name VARCHAR(100) NOT NULL,
    location VARCHAR(200)
);

CREATE TABLE log_Shipments (
    shipment_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    shipment_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'In Transit',
    FOREIGN KEY (order_id) REFERENCES sales_Orders(order_id),
    FOREIGN KEY (warehouse_id) REFERENCES log_Warehouses(warehouse_id)
);
