/*
   Funciones de Agregado
   COUNT(*)
   COUNT(CAMPO)
   MAX()
   MIN()
   AVG()
   SUM()

   Nota: Estas funciones por si solas
   generan un resultado escalar (solo un registro)

   GROUP BY 
   HAVING 

   
*/

SELECT * 
FROM Orders;

SELECT 
	COUNT(*) AS [Numero de Ordenes]
FROM Orders;

SELECT 
	COUNT(shipregion) AS [N�mero de Regiones]
FROM Orders;

SELECT MAX(OrderDate) AS [�ltima Fecha Compra]
FROM Orders;

SELECT MAX(UnitPrice) AS [Precio m�s Alto]
FROM Products;

SELECT MIN(UnitsInStock) AS [Stock Minimo]
FROM Products;

-- total de ventas realizadas
SELECT 
	*, 
	(UnitPrice * Quantity - (1-Discount)) AS [Importe]
FROM [Order Details];

SELECT 
	ROUND(SUM(UnitPrice * Quantity - (1-Discount)), 2) 
	AS [TOTAL]
FROM [Order Details];

-- Seleccionar el promedio de ventas 

SELECT 
	ROUND(AVG(UnitPrice * Quantity - (1-Discount)), 2) 
	AS [PROMEDIO DE VENTAS]
FROM [Order Details];

-- SELECCIONAR EL NUMERO DE ORDENES
-- REALIZADAS A ALEMANIA
SELECT * 
FROM Orders;

SELECT *
FROM Orders
WHERE ShipCountry = 'Germany';

SELECT COUNT(*) AS [TOTAL DE ORDENES]
FROM Orders
WHERE ShipCountry = 'Germany'
AND CustomerID = 'LEHMS';

SELECT * 
FROM Customers;

-- Seleccionar la suma de las cantidad vendidas 
-- por cada ordenid (agrupadad)

SELECT 
	OrderID,SUM(Quantity) AS [Total de Cantidades]
FROM [Order Details]
GROUP BY orderid;

-- SELECCIONAR EL NUMERO PRODUCTOS POR CATEGORIA
SELECT 
	categoryid, 
	count(*) AS [NUMERO DE PRODUCTOS]
FROM Products
group by CategoryID;


SELECT 
	c.CategoryName AS [Categoria], 
	count(*) AS [NUMERO DE PRODUCTOS]
FROM Products AS p
INNER JOIN Categories AS c
ON p.CategoryID = c.CategoryID
group by c.CategoryName;

SELECT 
	c.CategoryName AS [Categoria], 
	count(*) AS [NUMERO DE PRODUCTOS]
FROM Products AS p
INNER JOIN Categories AS c
ON p.CategoryID = c.CategoryID
WHERE c.CategoryName IN ('Beverages','Meat/Poultry')
group by c.CategoryName;

-- Obtener el total de pedidos realizados por cada cliente 
-- Otener el n�mero total de pedidos que ha tenido cada empleado

SELECT 
	EmployeeID AS [N�mero de Empleado], 
	COUNT(OrderID) AS [Total de Ordenes]
FROM Orders
GROUP BY EmployeeID
ORDER BY [Total de Ordenes] DESC;

SELECT 
	e.FirstName, 
	e.LastName, 
	COUNT(OrderID) AS [Total de Ordenes]
FROM Orders AS o
INNER JOIN Employees AS e
ON o.EmployeeID = e.EmployeeID
GROUP BY e.FirstName, 
		 e.LastName
ORDER BY [Total de Ordenes] DESC;



SELECT 
	CONCAT(e.FirstName,' ',e.LastName) AS [Nombre Completo], 
	COUNT(OrderID) AS [Total de Ordenes]
FROM Orders AS o
INNER JOIN Employees AS e
ON o.EmployeeID = e.EmployeeID
GROUP BY e.FirstName, 
		 e.LastName
ORDER BY [Total de Ordenes] DESC

-- Ventas totales por producto 

SELECT od.ProductID, ROUND(SUM (od.Quantity * od.UnitPrice * (1- Discount)), 2) AS [Ventas Totales]
FROM [Order Details] as od
WHERE ProductID IN (10,2,6)
GROUP BY od.ProductID;

SELECT TOP 1 p.ProductName, ROUND(SUM (od.Quantity * od.UnitPrice * (1- Discount)), 2) AS [Ventas Totales]
FROM [Order Details] as od
INNER JOIN Products AS p
ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY 2 DESC;

SELECT p.ProductName, ROUND(SUM (od.Quantity * od.UnitPrice * (1- Discount)), 2) AS [Ventas Totales]
FROM [Order Details] as od
INNER JOIN Products AS p
ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY 2 DESC;



-- Calcular cuantos pedidos se realizaron por a�o
	SELECT DATEPART(YY, OrderDate) AS [A�O] 
	,COUNT(*) AS [N�mero de pedidos]
	FROM Orders
	GROUP BY DATEPART(YY, OrderDate);

-- Cuantos productos ofrece cada proveedor
SELECT 
	s.CompanyName AS [Proveedor], 
	COUNT(*) AS [Numero de Productos] 
FROM Products as p
INNER JOIN Suppliers AS s
ON p.SupplierID = s.SupplierID
GROUP BY s.CompanyName
ORDER BY 2 DESC;

-- Seleccionar el n�mero de pedidos por cliente que hayan realizado m�s
-- de 10. 

SELECT 
	c.CompanyName AS [Cliente] 
	,COUNT(*) AS [N�mero de pedidos]
FROM Orders AS o
INNER JOIN Customers AS c
ON o.CustomerID = c.CustomerID
GROUP BY c.CompanyName
HAVING COUNT(*) > 10;

-- Seleccionar los mpleados que hayan gestionado pedidos por un total
-- superior a 10000 en ventas (Mostrar el id del empleado, el nombre y total de
-- compras)

SELECT
     o.EmployeeID AS [Nombre Empleado]
    ,CONCAT (e.FirstName, ' '  ,e.LastName) AS [Nombre Completo] 
	,ROUND(SUM (od.UnitPrice * od.Quantity * ( 1 - od.discount)), 2) AS 
	[Total de Ventas]
FROM [Order Details] AS od
	INNER JOIN Orders AS o 
	ON od.OrderID = o.OrderID
	INNER JOIN Employees AS e
	ON e.EmployeeID = o.EmployeeID
	GROUP BY o.EmployeeID, e.FirstName, e.LastName;



-- Seleccionar el n�mero de productos vendidos en mas de 20 pedidos
-- Mostrar el id del producto el nombre del producto, el n�mero de ordenes



