
--¿Cu´antos empleados en total trabajan en la compañia?

SELECT count(employeeNumber)
from employees;
--¿Cu´antos clientes est´an registrados por cada pa´ıs?

select country,count(customerNumber)
from customers
group by country;

--¿Cu´al es el precio de venta sugerido (MSRP) m´as alto y m´as bajo de todo el cat´alogo?
select MAX(MSRP),
       MIN(MSRP)
from products;

--¿De cu´anto fue el cheque de mayor valor que se recibido en la historia de la empresa?
SELECT MAX(PriceEach)
from orderdetails;

--¿En qu´e fecha exacta se recibi´o el primer pedido (la orden m´as antigua) en la tienda?
select MIN(orderDate)
from orders;

--¿Cu´antas unidades de un mismo producto suele pedir un cliente en cada l´ınea de orden?

select productCode, COUNT(orderLineNumber) as ordenes_totales
from orderdetails
group by productCode;

--Obt´en la lista de todos los clientes y ord´enelos alfab´eticamente por su nombre de la A a la Z
select customerName
from customers
order by customerName asc;

--¿Cu´al es el precio m´ınimo, m´aximo y promedio de los productos?, pero separado por cada
--”L´ınea de Producto”. Adem´as, se debe ignorar las categor´ıas baratas (solo ver las que promedien m´as de 45 d´olares) y ordenar el reporte de la m´as cara a la m´as barata.
select MIN(MSRP) as precio_minimo,
       MAX(MSRP) as precio_maximo,
       AVG(MSRP) AS precio_promedio,
       productLine
FROM products
group BY productLine
HAVING AVG(MSRP) > 45
ORDER BY precio_maximo desc;

--Se necesita un reporte financiero que diga todo sobre los h´abitos de pago de cada cliente.
--Saber cu´antas veces ha pagado, cu´anto dinero ha dejado en total, cu´al es su pago promedio, y
--cu´ales han sido su pago m´as alto y el m´as bajo. Para enfocarse en clientes recurrentes, filtrar
--solo aquellos que tengan m´as de 2 pagos registrados.

select customerNumber,
       count(customerNumber) as total_ordenes,
       sum(amount) as total_pagado,
       AVG(amount) as promedio_pagado,
       MIN(amount) as minimo_pagado,
       MAX(amount) AS maximo_pagado
from payments
group by customerNumber
HAVING count(customerNumber) > 2;

--Evaluar la rentabilidad y el volumen de las ´ordenes. Por cada orden de venta, contar cu´antos
--tipos de productos diferentes incluye, sumar el total de piezas f´ısicas compradas, y ver el
--precio promedio, m´aximo y m´ınimo de los art´ıculos de esa orden. Solo interesan las ´ordenes
--mayoristas, es decir, aquellas donde la suma total de unidades supere las 500 piezas.

select productCode,
       quantityOrdered * priceEach as ventas_totales,
       count(orderNumber) as numero_ordenes,
       count(productCode) as cantidad_producto,
       sum(quantityOrdered) as suma_cantidad_ordenes,
       avg(priceEach) as precio_promedio,
       min(priceEach) as precio_minimo,
       max(priceEach) as precio_maximo
from orderdetails
group by orderNumber
HAVING SUM(quantityOrdered) > 500;

--Ejericio joins
--Inventario que no se est a vendiendo
SELECT p.productCode, 
       p.productName, 
       p.quantityInStock,
       p.quantityInStock * p.buyPrice AS valor_inmovilizado
FROM products p
LEFT JOIN orderdetails od ON p.productCode = od.productCode
WHERE od.productCode IS NULL
ORDER BY valor_inmovilizado DESC;

--Identificar a los clientes que est´an registrados en la base de datos, pero que jam´as han hecho
un pago (quiz´as cancelaron la orden antes de pagar o es un registro basura)
SELECT c.customerNumber, 
       c.customerName, 
       c.country
FROM customers c
LEFT JOIN payments p ON c.customerNumber = p.customerNumber
WHERE p.customerNumber IS NULL;

--Reconstruir una factura completa cruzando la orden (orders), el detalle de lo que se compr´o
--(orderdetails) y el nombre del producto (products). (Ver el n´umero de orden, la fecha, el
--nombre real del auto comprado, la cantidad y el precio cobrado.)

SELECT o.orderNumber,
       o.orderDate,
       p.productName,
       od.quantityOrdered,
       od.priceEach,
       od.quantityOrdered * od.priceEach AS total_linea
FROM orders o
INNER JOIN orderdetails od ON o.orderNumber = od.orderNumber
INNER JOIN products p      ON od.productCode = p.productCode
ORDER BY o.orderNumber, od.orderLineNumber;

--El equipo de marketing quiere lanzar una campa˜na publicitaria separada para cada categor´ıa
--de producto en cada una de las ciudades donde hay oficina. Necesitan una lista de todas las
--combinaciones posibles para asignar presupuestos.

SELECT pl.productLine,
       ci.city
FROM productlines pl
CROSS JOIN (SELECT DISTINCT city FROM offices) ci
ORDER BY ci.city, pl.productLine;

--El equipo de log´ıstica quiere un reporte de las ´ordenes que ya fueron enviadas (Shipped).
--Necesitan saber el nombre del cliente y desde qu´e ciudad opera la oficina del vendedor que
--cerr´o ese trato.
SELECT o.orderNumber,
       c.customerName,
       off.city AS ciudad_oficina
FROM orders o
INNER JOIN customers c  ON o.customerNumber = c.customerNumber
INNER JOIN employees e  ON c.salesRepEmployeeNumber = e.employeeNumber
INNER JOIN offices off  ON e.officeCode = off.officeCode
WHERE o.status = 'Shipped';






select c.customerName,
       c.country,
       c.creditLimit
from customers c
left join orders o on c.customerNumber = o.customerNumber
where o.customerNumber is null;

-- Con UNION
SELECT country, 'Cliente' AS origen FROM customers
UNION
SELECT country, 'Oficina' FROM offices
ORDER BY country;

-- Con UNION ALL
SELECT country, 'Cliente' AS origen FROM customers
UNION ALL
SELECT country, 'Oficina' FROM offices
ORDER BY country;


