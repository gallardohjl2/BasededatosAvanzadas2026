-- Stored Procedure 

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
GO
-- Parametros OUTPUT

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

-- Crear un store procedure con parametrso de entrada y salida 
-- para calcular el area de un triangulo


/*================== lÓGICA DENTRO DEL SP =======================*/

-- CREAR UN SP QUE EVALUE LA EDAD DE UNA PERSONA

CREATE OR ALTER PROC usp_Persona_EvaluarEdad
  @edad int 
AS
BEGIN
    IF @edad >=18 AND @edad<=45
    BEGIN
        PRINT('Eres un Adulto sin pensión');
        PRINT('Ya merito');
    END
    ELSE
        PRINT('Eres menor de Edad');
END;
GO

-- EJECUTAR

EXEC usp_Persona_EvaluarEdad 22;
EXEC usp_Persona_EvaluarEdad @edad = 50;
GO

CREATE OR ALTER PROC usp_Valores_Imprimir 
    @n as int
AS 
BEGIN
    
    IF @n<=0
    BEGIN
        PRINT('ERROR: VALOR DE N NO VÁLIDO' )
        RETURN;
    END

    DECLARE @i AS INT;
    SET @i = 1;

    WHILE (@i<=@n)
    BEGIN
        PRINT CONCAT('Este es el número: ',@i);
        SET @i = @i + 1;
    END
END;
GO

-- Ejecutar

EXEC usp_Valores_Imprimir 10;
GO

CREATE OR ALTER PROC usp_Valores_Tabla
    @n as int
AS 
BEGIN
    
    IF @n<=0
    BEGIN
        PRINT('ERROR: VALOR DE N NO VÁLIDO' )
        RETURN;
    END

    DECLARE @i AS INT;
    DECLARE @j INT = 1;
    SET @i = 1;

    WHILE @i<=@n
    BEGIN
        WHILE(@j<=10)
        BEGIN
            PRINT CONCAT(@i, '*' , @j,'=', @i*@j);
            SET @j = @j + 1;
        END
        PRINT CHAR(13) + CHAR(10)
        SET @i = @i + 1;
        SET @j = 1;
    END
END;
GO

-- Ejecutar
EXEC usp_Valores_Tabla 2;
GO
/*================== CASE =======================*/

-- Sirve para evaluar condiciones como un switch o if múltiple

CREATE OR ALTER PROC usp_Calificacion_Evaluar
    @calificacion AS INT
AS
BEGIN
    SELECT 
    CASE 
        WHEN @calificacion >= 90 THEN 'EXCELENTE'
        WHEN @calificacion >= 70 THEN 'APROBADO' 
        WHEN @calificacion >=60  THEN 'REGULAR' 
        ELSE 'NO ACREDITADO'
    END AS Resultado
END;
GO

-- Ejecutar
EXECUTE usp_Calificacion_Evaluar 89;

USE NORTHWND;

SELECT MAX(UnitPrice), min(UnitPrice)
FROM Products;

SELECT 
    ProductName, 
    UnitPrice, 
    CASE 
        WHEN UnitPrice>=200 THEN 'CARO'
        WHEN UnitPrice>100 THEN 'MEDIO'
        ELSE 'BARATO'
    END AS [CATEGORIA]
FROM Products;
GO

CREATE OR ALTER PROC usp_comision_ventas 
    @idCliente nchar(10)
AS 
BEGIN
     IF LEN(@idCliente) > 5
     BEGIN
        PRINT('el tamaño del id del clente debe ser de 5');
        RETURN;
     END

     IF NOT EXISTS(SELECT 1 FROM Customers WHERE CustomerID = @idCliente)
     BEGIN
        PRINT('CLIENTE NO EXISTE');
        RETURN;
     END

     DECLARE @comision DECIMAL(10,2);
     DECLARE @total MONEY
     
     SET @total =  (
                       SELECT SUM(UnitPrice * Quantity) 
                       FROM [Order Details] AS od  
                       INNER JOIN Orders AS o 
                       ON o.OrderID = od.OrderID
                       WHERE o.CustomerID = @idCliente
                    );

    -- TODO: contiuar con el case de comision y terminar el store
      

    --  SET @comision =
    --  CASE 
    --     WHEN    

END;
GO

SELECT o.CustomerID ,SUM(od.Quantity * od.UnitPrice) AS [Total]
FROM [Order Details] AS od
INNER JOIN Orders AS o
ON o.OrderID = od.OrderID
GROUP BY o.CustomerID




SELECT * FROM Customers


