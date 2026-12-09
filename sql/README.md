# Actividad 2.2 — Consultas SQL en ClassicModels

Esta carpeta reúne las consultas para la actividad 2.2 de la Guía de Aprendizaje N.º 2. Los integrantes responsables de esta actividad deben completar y validar las consultas usando la base de datos **ClassicModels**.

## Requerimientos

1. Contar los empleados de la compañía.
2. Contar los clientes registrados en cada país.
3. Encontrar los valores máximo y mínimo de `MSRP` del catálogo.
4. Encontrar el pago (`amount`) de mayor valor recibido.
5. Obtener la fecha del pedido más antiguo.
6. Consultar cuántas unidades se solicitan de un producto en las líneas de pedido.
7. Listar todos los clientes en orden alfabético por nombre.
8. Por línea de producto, calcular precio mínimo, máximo y promedio; conservar líneas con promedio mayor a 45 y ordenar de mayor a menor.
9. Por cliente, resumir cantidad de pagos, total, promedio, máximo y mínimo; mostrar clientes con más de dos pagos.
10. Por pedido, calcular productos diferentes, unidades totales y precios promedio, máximo y mínimo; conservar pedidos con más de 500 unidades.
11. Identificar productos del inventario que no registran ventas.
12. Identificar clientes que no tienen pagos registrados.
13. Reconstruir el detalle de una factura con pedido, fecha, producto, cantidad y precio cobrado.
14. Generar todas las combinaciones entre líneas de producto y ciudades donde hay oficinas.
15. Listar pedidos enviados (`Shipped`) junto con el cliente y la ciudad de la oficina del representante de ventas.

## Archivos y organización

- `Ejercicio_sql_guia_2.sql`: archivo de trabajo SQL existente; contiene consultas en desarrollo. Numera y comenta cada ejercicio para relacionarlo con la lista anterior.
- `query_1.sql`: archivo vacío actualmente. Antes de usarlo, acuerden con el equipo si será el archivo final o si se continuará con `Ejercicio_sql_guia_2.sql`, evitando mantener dos copias divergentes.

Se recomienda incluir en el script una sección por punto, comentarios breves y consultas compatibles con el motor SQL utilizado en clase. Verifiquen que las tablas y columnas correspondan al esquema ClassicModels.

## Evidencias para la entrega

Para cada requerimiento, la entrega académica debe incluir la consulta ejecutada, una captura legible del resultado y una interpretación breve de los datos. Las capturas e interpretaciones se incorporan al documento PDF final, de acuerdo con la guía.

## Trabajo colaborativo

Los compañeros responsables deben completar las consultas, ejecutarlas contra ClassicModels y revisar que cada resultado responda al requerimiento. Antes de integrar cambios, coordinen qué archivo será la versión única de entrega y eviten subir consultas sin verificar.
