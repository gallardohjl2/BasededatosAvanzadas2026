USE [NORTHWND];
-- Cada Producto con el total de productos de toda la tabla

SELECT 
    ProductID,
    ProductName,
    UnitPrice,
    COUNT(*) OVER() AS TotalProductos
FROM Products;

SELECT
    p.ProductID,
    p.ProductName,
    p.CategoryID,
    COUNT(*) OVER(PARTITION BY p.CategoryID) AS ProductosEnCategoria
FROM Products p
ORDER BY p.CategoryID, p.ProductName;

SELECT
    p.ProductName,
    p.CategoryID,
    p.UnitPrice,
    AVG(p.UnitPrice) OVER(PARTITION BY p.CategoryID) AS PromedioCategoria,
    p.UnitPrice - AVG(p.UnitPrice) OVER(PARTITION BY p.CategoryID) AS DiferenciaVsPromedio
FROM Products p
ORDER BY p.CategoryID, p.UnitPrice DESC;