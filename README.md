# 🍪 CookieFactoryDB

A **SQL Server project** simulating the operations of a cookie factory.  
The database includes **warehouse, production, sales, and logistics modules**, with **KPI views and queries** to support analysis and dashboards.

---

## 📂 Project Structure

```
01_create_tables.sql     -- Database schema (all tables)
02_insert_data.sql       -- Sample dataset (raw materials, suppliers, recipes, batches, sales, shipments)
03_views_kpis.sql        -- Predefined KPI views for analysis
queries_warehouse.sql    -- Example queries for the Warehouse module
queries_production.sql   -- Example queries for the Production module
queries_sales.sql        -- Example queries for the Sales module
queries_logistics.sql    -- Example queries for the Logistics module
queries_highlights.sql   -- Portfolio-friendly queries with explanations (tutorial style)
```

---

## 🚀 How to Run

1. Open **SQL Server Management Studio (SSMS)**.  
2. Run the scripts **in this order**:
   1. `01_create_tables.sql`  
   2. `02_insert_data.sql`  
   3. `03_views_kpis.sql`  
   4. Any of the `queries_*.sql` files  

---

## 📊 KPI Views

The project includes views to track performance across the factory:

- **Warehouse**:  
  - `vwh_LowStock` → materials below minimum stock  
  - `vwh_StockValueByCategory` → inventory value by category  

- **Production**:  
  - `vprod_BatchesByMonth` → cookies produced per month  
  - `vprod_ProductionByRecipe` → total cookies per recipe  

- **Sales**:  
  - `vsales_RevenueByRecipeMonth` → revenue trends  
  - `vsales_TopCustomers` → top customers by revenue  

- **Logistics**:  
  - `vlog_OnTimeDeliveryRate` → % shipments delivered within 3 days  
  - `vlog_AvgShippingDelay` → average delivery time in days  

- **Dashboard Summary**:  
  - `vdash_Summary` → single row with headline KPIs  

---

## 📈 Example Use Cases

- Find **materials below minimum stock** for reordering.  
- Track **monthly production trends** by recipe.  
- Identify **top customers** and their favorite cookies.  
- Measure **on-time delivery rate** for logistics.  
- Build an **Excel dashboard** connected to SQL Server using these views.  

---

## 💡 Portfolio Value

This project demonstrates:

- **Database modeling** (multiple domains: warehouse, production, sales, logistics).  
- **SQL querying and views** for KPIs.  
- **Integration with Excel/BI tools** for dashboards.  
- **Organized project structure** using separate scripts for schema, data, and queries.  

---

## 🧑‍💻 Author

Created by **[Nahuel Moreno Yalet]** — Data Analyst & Data Scientist.  
📩 Feel free to connect with me on [LinkedIn](https://www.linkedin.com/in/nmyalet) or check more projects on my GitHub.

---
