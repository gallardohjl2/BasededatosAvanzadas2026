# Funciones de Ventana 

1 ¿Qué es una función de ventana?

Es una función que calcula algo (suma, conteo, ranking, etc.) pero sin colapsar filas como lo hace GROUP BY.

- Con GROUP BY: reduces filas (resumen).
- Con ventana: mantienes cada fila y además agregas un resultado calculado “alrededor” de esa fila.

La idea clave es:

> “Calcula sobre un conjunto de filas relacionado con esta fila, pero no me quites las filas originales.”

2 La pieza central: OVER(...)

Las funciones de ventana siempre usan:

``` sql
... OVER (PARTITION BY ... ORDER BY ... )

```

2.1 PARTITION BY (como “GROUP BY”, pero sin colapsar)

Divide los datos en grupos lógicos, por ejemplo: por cliente, por empleado, por año.

2.2 ORDER BY (orden dentro de cada partición)

Sirve para ranking o acumulados (running totals), porque define “antes” y “después”.

3. Empecemos con algo simple: ver el total sin perder filas

> Ejemplo: cada producto con el total de productos de toda la tabla.

```sql
SELECT 
    ProductID,
    ProductName,
    UnitPrice,
    COUNT(*) OVER() AS TotalProductos
FROM Products;
```

COUNT(*) OVER() cuenta toda la tabla, pero cada fila sigue apareciendo.

4. PARTITION BY: totales por categoría (sin agrupar)

> Queremos: cada producto y además “¿cuántos productos hay en su categoría?”

SELECT
    p.ProductID,
    p.ProductName,
    p.CategoryID,
    COUNT(*) OVER(PARTITION BY p.CategoryID) AS ProductosEnCategoria
FROM Products p
ORDER BY p.CategoryID, p.ProductName;

Observa:

- Los productos no se juntan como con GROUP BY.
- Solo se añade la columna calculada.

5 Ventanas con agregados: SUM, AVG, MIN, MAX “por grupo”

< Ejemplo: precio del producto vs promedio de su categoría.

```sql
SELECT
    p.ProductName,
    p.CategoryID,
    p.UnitPrice,
    AVG(p.UnitPrice) OVER(PARTITION BY p.CategoryID) AS PromedioCategoria,
    p.UnitPrice - AVG(p.UnitPrice) OVER(PARTITION BY p.CategoryID) AS DiferenciaVsPromedio
FROM Products p
ORDER BY p.CategoryID, p.UnitPrice DESC;
```

Esto es súper común para comparar cada fila contra su grupo.