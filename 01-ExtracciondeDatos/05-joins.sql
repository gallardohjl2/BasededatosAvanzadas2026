/*
  INNER JOIN
*/

SELECT 
	c.CustomerID,
	c.CompanyName, 
	o.OrderID, 
	o.OrderDate
FROM customers AS c
INNER JOIN Orders AS o
ON c.CustomerID = o.CustomerID;

/*
  LEFT JOIN
*/

SELECT 
	c.CustomerID,
	c.CompanyName, 
	o.OrderID, 
	o.OrderDate
FROM customers AS c
LEFT JOIN Orders AS o
ON c.CustomerID = o.CustomerID;

SELECT 
	c.CustomerID,
	c.CompanyName, 
	o.OrderID, 
	o.OrderDate
FROM Orders AS o
LEFT JOIN Customers AS c
ON c.CustomerID = o.CustomerID;

/*
  RIGT JOIN
*/

SELECT 
	c.CustomerID,
	c.CompanyName, 
	o.OrderID, 
	o.OrderDate
FROM Orders AS o
RIGHT JOIN Customers AS c
ON c.CustomerID = o.CustomerID;

/*
  FULL JOIN
*/

SELECT 
	c.CustomerID,
	c.CompanyName, 
	o.OrderID, 
	o.OrderDate
FROM Orders AS o
FULL JOIN Customers AS c
ON c.CustomerID = o.CustomerID;