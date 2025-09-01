-- Use the database
USE CookieFactoryDB;
GO

-- 1. All recipes with description
SELECT recipe_id, recipe_name, description
FROM prod_Recipes;

-- 2. Ingredients for a recipe (e.g., Chocolate Chip Cookies)
SELECT r.recipe_name, m.material_name, rm.quantity
FROM prod_RecipeMaterials rm
JOIN prod_Recipes r ON rm.recipe_id = r.recipe_id
JOIN wh_RawMaterials m ON rm.material_id = m.material_id
WHERE r.recipe_name = 'Chocolate Chip Cookies';

-- 3. Total cookies produced per recipe
SELECT r.recipe_name, SUM(b.quantity_produced) AS total_produced
FROM prod_Batches b
JOIN prod_Recipes r ON r.recipe_id = b.recipe_id
GROUP BY r.recipe_name;