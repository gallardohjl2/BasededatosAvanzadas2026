# Store Procedure

## Fundamentos

1️⃣ ¿Qué es un Stored Procedure?

Es un bloque de código SQL guardado dentro de la base de datos (**un objeto de la BD**) que puede ejecutarse cuando se necesite

Es similar a una función o método en programación:

Ventajas.

1. Reutilización de Código
2. Mejor Rendimiento
3. Mayor Seguridad (Evitar la Inyección SQL)
4. Centralización de la lógica del Negocio
5. Menos tráfico entre la aplicación y el servidor

```sql
CREATE PROCEDURE usp_objeto_accion
 [Parameters]
 AS
 BEGIN
   -- Body 
 END;

CREATE PROC usp_objeto_accion
 [Parameters]
 AS
 BEGIN
   -- Body 
 END;

 CREATE OR ALTER PROCEDURE usp_objeto_accion
 [Parameters]
 AS
 BEGIN
   -- Body 
 END;

 CREATE OR ALTER PROC usp_objeto_accion
 [Parameters]
 AS
 BEGIN
   -- Body 
 END;
 ```

 2️⃣ Parametros en Stored procedures

Los parametros permiten enviar datos a los sp

```sql
CREATE DATABASE bdstored;
GO
USE bdstored;
GO

CREATE OR ALTER PROC spu_persona_saludar 
    @nombre  VARCHAR(50) -- Parametro de entrada
AS    
BEGIN
    PRINT 'Hola ' + @nombre;
END;
GO

EXEC spu_persona_saludar  'Arcadio';
EXEC spu_persona_saludar  'Roberta';
EXEC spu_persona_saludar  'Monico';
EXEC spu_persona_saludar  'Luisa';
GO

SELECT CustomerID, CompanyName, City, Country  
INTO customers
FROM 
NORTHWND.dbo.Customers;
GO

-- Relizar un store que reciba un parametro de un cliente en particular y 
-- lo muestre 
CREATE OR ALTER PROCEDURE spu_cliente_consultarporid
    @Id CHAR(10)
AS 
BEGIN
    SELECT 
        CustomerID AS [NUMERO], 
        CompanyName AS [CLIENTE], 
        City AS [CIUDAD], 
        Country AS [PAIS] 
    FROM customers
    WHERE CustomerID = RTRIM(@Id);
END;


EXEC spu_cliente_consultarporid 'ANTON';
GO



SELECT * FROM customers
WHERE EXISTS (SELECT 1 
FROM customers
WHERE CustomerID = 'ANTONT') 

DECLARE @valor int 

SET @valor = (SELECT 1 
FROM customers
WHERE CustomerID = 'ANTON');

IF @valor = 1
BEGIN
    PRINT 'Existe' 
END
ELSE 
BEGIN
    PRINT 'No existe'
END;
GO



CREATE OR ALTER PROCEDURE spu_cliente_consultarporid2
    @Id CHAR(10)
AS 
BEGIN

    IF LEN(@id) > 5
       BEGIN
        --RAISERROR('EL ID DEL CLIENTE DEBE SER MENOR O IGUAL A 5', 16, 1);
       THROW 5001, 'EL NUMERO DE CLIENTE DEBE SER MENOR O IGUAL A 5', 1;
       RETURN
       END;

    IF EXISTS (SELECT 1 FROM customers WHERE CustomerID = @id)
    BEGIN
        SELECT 
        CustomerID AS [NUMERO], 
        CompanyName AS [CLIENTE], 
        City AS [CIUDAD], 
        Country AS [PAIS] 
        FROM customers
        WHERE CustomerID = @Id;

        RETURN;
    END
    
    PRINT 'EL CLIENTE NO EXISTE';
END;



EXEC spu_cliente_consultarporid2 @Id = 'ANTON';

DECLARE @id2 AS CHAR(10) = (SELECT customerId FROM customers WHERE customerid = 'ANTON');

exec spu_cliente_consultarporid2 @id2;

DECLARE @id3 CHAR(10);

SELECT @ID3 = (SELECT customerId FROM customers WHERE customerid = 'ANTON');

exec spu_cliente_consultarporid2 @id3;

```

3️⃣ PARAMETROS OUTPUT

Los parametros OUTPUT devuelven valores al usuario

```sql
CREATE OR ALTER PROC spu_operacion_sumar 
    @a INT, 
    @b AS INT, 
    @resultado INT OUTPUT
AS
BEGIN
    SET @resultado = @a + @b;
END;

-- Utilizar la variable de salida

DECLARE @res INT;
EXEC spu_operacion_sumar 4, 5, @res OUTPUT;
SELECT @res AS [SUMA];
GO
```
4️⃣ Lógica dentro del SP

Puedes usar:

- IF
- IF/ELSE
- WHILE
- VARIABLES
- CASE


