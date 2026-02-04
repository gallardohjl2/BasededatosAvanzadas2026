-- Consultas Simples 
use Northwnd;

-- Seleccionar cada una de las tablas de la bd northwind

SELECT *
FROM customers;
GO

SELECT * 
FROM Employees;
GO

SELECT *
FROM Orders;

SELECT *
FROM OrderDetails;

SELECT *
FROM Shippers;

SELECT *
FROM Suppliers;

SELECT *
FROM Products;

-- PROYECCIÓN DE LA TABLA

SELECT ProductName, UnitsInStock, UnitPrice
FROM Products;

-- Alias de Columna

SELECT 
	ProductName AS NombreProducto, 
	UnitPrice 'Unidades Medida',
	UnitPrice AS [Precio Unitario]
FROM Products;

-- Campo calculado Y ALIAS DE TABLA
SELECT 
	[Order Details].OrderID AS [NUMERO DE ORDEN], 
	Products.ProductID AS [NUMERO DE PRODUCTO], 
	ProductName AS 'NOMBRE DE PRODUCUTO', 
	Quantity CANTIDAD, 
	Products.UnitPrice AS PRECIO, 
	(Quantity * [Order Details].UnitPrice) AS SUBTOTAL
FROM [Order Details]
INNER JOIN 
Products 
ON Products.ProductID = [Order Details].ProductID;

SELECT 
	od.OrderID AS [NUMERO DE ORDEN], 
	pr.ProductID AS [NUMERO DE PRODUCTO], 
	ProductName AS 'NOMBRE DE PRODUCTO', 
	Quantity CANTIDAD, 
	od.UnitPrice AS PRECIO, 
	(Quantity * od.UnitPrice) AS SUBTOTAL
FROM [Order Details] AS od
INNER JOIN 
Products pr
ON pr.ProductID = od.ProductID;


-- Operadores Relacionales (<, >, <=, >=, =, != o <>)
-- Mostrar todos los productos con precio mayor a 20
SELECT 
	ProductName AS [Nombre Producto],
	QuantityPerUnit AS [Descripción],
	UnitPrice AS [Precio]
FROM Products
WHERE UnitPrice > 20;

-- Seleccionar todos los clientes que no sean de Mexico
SELECT * 
FROM Customers
WHERE country <> 'Mexico';

-- Seleccionar todos aquellas ordenes realizadas en 1997
SELECT 
	OrderID AS [Número de Orden], 
	OrderDate AS [Fecha de Orden],
	YEAR (OrderDate) AS [Año con Year], 
	DATEPART (YEAR, OrderDate) AS [Año con DATEPART]
FROM Orders
WHERE YEAR(OrderDate) = 1997;

SELECT 
	OrderID AS [Número de Orden], 
	OrderDate AS [Fecha de Orden],
	YEAR (OrderDate) AS [Año con Year], 
	DATEPART (YEAR, OrderDate) AS [Año con DATEPART], 
	DATEPART (QUARTER, OrderDate) AS Trimestre, 
	DATEPART (WEEKDAY, OrderDate) AS [Día Semana], 
	DATENAME (WEEKDAY, OrderDate) AS [Nombre Día Semana]
FROM Orders
WHERE YEAR(OrderDate) = 1997;

set Language Spanish
SELECT 
	OrderID AS [Número de Orden], 
	OrderDate AS [Fecha de Orden],
	YEAR (OrderDate) AS [Año con Year], 
	DATEPART (YEAR, OrderDate) AS [Año con DATEPART], 
	DATEPART (QUARTER, OrderDate) AS Trimestre, 
	DATEPART (WEEKDAY, OrderDate) AS [Día Semana], 
	DATENAME (WEEKDAY, OrderDate) AS [Nombre Día Semana]
FROM Orders
WHERE YEAR(OrderDate) = 1997;


-- Operadores Lógicos (AND, OR, NOT)

-- Seleccionar los productos que un precio mayor a 20 
-- y un stock mayor a 30
SELECT 
	ProductID AS [Número Producto], 
	ProductName AS [Nombre del Producto],
	UnitsInStock AS [Existencia], 
	UnitPrice AS [Precio], 
	(UnitPrice * UnitsInStock) AS [Costo Inventario]
FROM Products
WHERE UnitPrice > 20 
AND UnitsInStock >30;

-- Seleccionar a los clientes de Estados unidos o 
-- Canada

SELECT 
	[CustomerID], 
	[CompanyName], 
	city, 
	country,
	[Address]
FROM Customers
WHERE country = 'usa' 
      OR country = 'canada';

-- Seleccionar los clientes de Brazil, rio de janeiro 
-- y que te tengan región

SELECT *
FROM Customers
WHERE Country = 'brazil' 
AND city = 'Rio de Janeiro'
AND region IS NOT NULL;

-- OPERADOR IN
-- Seleccionar todos los clientes de USA, Alemania y Francia
SELECT * 
FROM Customers
WHERE country = 'USA'
OR country = 'Germany'
OR country = 'France'
ORDER BY country ;

SELECT * 
FROM Customers
WHERE country IN('USA','Germany','France')
ORDER BY country DESC;

SELECT CategoryName
FROM Categories
WHERE CategoryID IN (1,4,8);

SELECT e.EmployeeID, 
CONCAT(e.FirstName, e.LastName) AS Fullname, 
o.OrderDate
FROM Orders AS o
INNER JOIN Employees e
ON o.EmployeeID = e.EmployeeID
WHERE o.employeeId IN (5,6,7)
ORDER BY 2 DESC;

SELECT *
FROM Employees
WHERE EmployeeID IN (5,6,7);

-- Seleccionar todos los clientes que no sean de alemania, 
-- Mexico y Argentina

SELECT * 
FROM Customers
WHERE Country NOT IN ('Mexico', 'Germany', 'Argentina')
ORDER BY country;

-- OPERADOR BETWEEN 

-- Seleccionar todos los productos que su precio 
-- este entre 10 y 30

SELECT ProductName, UnitPrice AS [precio]
FROM products
WHERE UnitPrice >= 10 
AND UnitPrice <=30
ORDER BY [precio] DESC;

SELECT ProductName, UnitPrice AS [precio]
FROM products
WHERE UnitPrice BETWEEN 10 AND 30
ORDER BY [precio] DESC;

-- Seleccionar todas las ordenes de 1995 a 1997
SELECT *
FROM Orders
WHERE DATEPART(YEAR, OrderDate) BETWEEN 1995 AND 1997;

-- SELECCIONAR TODOS LOS PRODUCTOS QUE NO ESTEN EN UN PRECIO
-- ENTRE 10 Y 20

SELECT *
FROM Products
WHERE UnitPrice NOT BETWEEN 10 AND 20;

-- OPERADOR LIKE
-- WILDCARDS (%, _, [], [^])

-- Seleccionar todos los clientes en donde su 
-- nombre comience con 'a'

SELECT *
FROM Customers
WHERE CompanyName LIKE 'a%';

SELECT *
FROM Customers
WHERE CompanyName LIKE 'an%';

-- Seleccionar todos los clientes de una ciudad 
-- que comienza con L, seguido de cualquier caracter, 
-- despues nd y que termine con dos caracteres cualesquiera

SELECT *
FROM Customers
WHERE city LIKE 'L_nd__';

-- Seleccionar todos los clientes que su nombre termine con a

SELECT *
FROM customers
WHERE companyName LIKE '%a';

-- Devolver todos los clientes que en la ciudad contenga la 
-- letra "l"
SELECT CustomerID, CompanyName, City
FROM Customers
WHERE City LIKE '%la%';

-- Devolver todos los clientes 
-- que comienzan con "a" o 
-- comienzan con "b"
SELECT CustomerID, CompanyName, City
FROM Customers
WHERE CompanyName LIKE 'a%'
OR CompanyName LIKE 'b%';
GO

-- Devolver todos los clientes que comienzan con "b"
-- y terminan con s

SELECT CustomerID, CompanyName, City
FROM Customers
WHERE CompanyName LIKE 'b%s';

SELECT CustomerID, CompanyName, City
FROM Customers
WHERE CompanyName LIKE 'b%'
AND CompanyName LIKE '%s';

-- Devolver todos los clientes que comiencen con "a"
-- y que tengan almenos tres caracteres de longitud

SELECT CustomerID, CompanyName, City
FROM Customers
WHERE CompanyName LIKE 'a__%';

-- Devolver todos los clientes que tengan r
-- en la segunda posición 

SELECT CustomerID, CompanyName, City
FROM Customers
WHERE CompanyName LIKE '_r%';


-- Devolver todos los clientes que contengan a,b o c 
-- al inicio
SELECT CustomerID, CompanyName, City
FROM Customers
WHERE CompanyName LIKE '[abc]%'

SELECT CustomerID, CompanyName, City
FROM Customers
WHERE CompanyName LIKE '[^abc]%'

SELECT CustomerID, CompanyName, City
FROM Customers
WHERE CompanyName NOT LIKE '[abc]%';


SELECT CustomerID, CompanyName, City
FROM Customers
WHERE CompanyName LIKE '[a-f]%';

-- Seleccionar todos los clientes de usa, 
-- mostrando solo los 3 primeros
SELECT TOP 3 *
FROM Customers
WHERE Country = 'USA';

-- Seleccionar todos los clientes ordenados de 
-- forma ascendente por su número de cliente,
-- pero saltando las primeras cinco filas (offset)

SELECT *
FROM Customers
ORDER BY CustomerID ASC 

SELECT *
FROM Customers
ORDER BY CustomerID ASC 
OFFSET 5 ROWS;


-- Seleccionar todos los clientes ordenados de 
-- forma ascendente por su número de cliente,
-- pero saltando las primeras cinco filas y mostrar las 
-- siguientes 10 (offset y FETCH)

SELECT *
FROM Customers
ORDER BY CustomerID ASC 
OFFSET 5 ROWS
FETCH NEXT 10 ROWS ONLY;












