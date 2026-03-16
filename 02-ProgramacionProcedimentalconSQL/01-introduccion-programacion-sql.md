
# Fundamentos Programables

1. ¿Qué es la parte programable de T-SQL?

Es todo lo que permite:

- Usar variables 
- Control del Flujo
- Crear procedimientos Almacenados (Store Procedures)
- Manejar Errores
- Crear Funciones
- Usar transacciones
- Disparadores (Triggers)

Nota:  Es convertir SQL en un lenguaje casi como C/java pero dentro del engine

2. Variable 
Una variable almacena un valor temporal


```sql
/*================== Variables =========================*/ 
DECLARE @Edad INT
SET @Edad = 42

SELECT @Edad AS Edad
PRINT CONCAT('La edad es: ', ' ',@Edad)

/* ================= Ejercicios con Variables =======================*/

/*
  1. Declarar una variable precio
  2. Asignarle el valor de 150
  3. Calcular el iva del 16%
  4. Mostrar el total
*/

DECLARE @Precio MONEY = 150 -- Se le asigna un valor inicial 
DECLARE @total MONEY

SET @total = @precio * 1.16

SELECT @total AS [Total]

```
3. IF/ELSE

Permite ejecutar código según una condición 

```sql
  DECLARE @edad2 INT
  SET @edad2 = 18

  IF @edad2 >= 18
  BEGIN
      PRINT 'Es mayor de Edad'
      PRINT 'Felicidades'
  END
  ELSE
    PRINT 'Es menor'
```

4. WHILE 

```sql
DECLARE @contador INT;
DECLARE @contador2 INT = 1;
SET @contador = 1;
SET @contador2 = 1;

WHILE @contador <= 5
BEGIN
    WHILE @contador2 <=5
    BEGIN    
      PRINT CONCAT(@contador, '-', @contador2);
      SET @contador2 = @contador2 + 1
    END;
    SET @contador2 = 1 
    SET @contador = @contador + 1;
END;
GO

-- Imprime los números del 10 al 1
DECLARE @i INT;
SET @i = 10;

WHILE @i>=1
BEGIN
    PRINT @i;
    SET @i = @i - 1;
END; 
```
## Procedimientos Almacenados (Stored Procedures)

5. ☝🏻¿Qué es un Stored Procedure?

Es un bloque de código guardado en la base de datos que se 
puede ejecutar cuando se necesite 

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
👺👺👺👺👺👺👺👺👺👺👻👻👻👻👻👻**Ejercicios**👻👻👻👻👻👻👻👻👽👽👽👽👽👽

```sql
CREATE OR ALTER PROC usp_fecha_mostrar 
AS
BEGIN
    SELECT GETDATE() AS [Fecha Actual];
END;
GO

CREATE OR ALTER PROC usp_fecha_mostrar2 
AS
BEGIN
    PRINT CAST(GETDATE() AS DATE);
END;
GO

EXEC usp_fecha_mostrar2;
GO
-- Crea un store procedure que muestre el nombre de la bd actual

CREATE OR ALTER PROC usp_nombredb_mostrar
AS
BEGIN
    SELECT DB_NAME() AS [NOMBRE_BD];
END;

EXEC usp_nombredb_mostrar;
```
