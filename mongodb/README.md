# Actividad 2.3 — Consultas MongoDB sobre películas

Esta carpeta reúne las consultas para la actividad 2.3 de la Guía de Aprendizaje N.º 2. Los integrantes responsables de esta actividad deben trabajar con la colección de películas utilizada durante las sesiones de formación y validar cada consulta en MongoDB.

## Requerimientos

### Consultas y filtros

1. Mostrar título y año de las películas de 1994, omitir el identificador y contar los resultados.
2. Encontrar películas con Tom Hanks.
3. Encontrar películas donde aparezcan Tom Hanks y Meg Ryan.
4. Encontrar películas de Science Fiction estrenadas desde 2000.
5. Encontrar películas que tengan simultáneamente los géneros Science Fiction y Action.
6. Contar películas con exactamente dos géneros y películas sin géneros.
7. Encontrar títulos que comiencen con `The `.
8. Encontrar películas con 20 o más actores.
9. Mostrar las cinco películas más recientes estrenadas desde 2020, en orden descendente.

### Agregaciones y análisis

10. Contar películas por década y ordenar cronológicamente.
11. Obtener los diez géneros más frecuentes.
12. Obtener los diez actores que aparecen en más películas.
13. Mostrar las tres películas con el reparto más numeroso.
14. Identificar el año con más películas.
15. Encontrar títulos repetidos y mostrar los cinco más repetidos con sus años.
16. Calcular el promedio de actores por película y década; comentar el resultado de la década de 2000.
17. Encontrar el género más frecuente de cada década, agrupando por década y género y ordenando antes de seleccionar el primero.
18. Encontrar los compañeros de reparto más frecuentes de Tom Hanks, excluyéndolo del resultado.
19. Clasificar las películas por cantidad de actores con los rangos `[0,1)`, `[1,3)`, `[3,6)`, `[6,20)` y `[20,100)` y contar cada grupo.
20. Por género, obtener primer año, último año y total de películas; mostrar géneros con más de 500 películas.
21. Usar `$facet` para devolver en una consulta el total por década, los cinco géneros principales y el número de películas con miniatura.
22. Crear un índice de texto en `title` y `extract`, buscar `alien` y ordenar por relevancia.
23. Crear una colección `actors`, con un documento por actor y su cantidad de películas, primer año y último año de actividad.
24. Usar `actors` y `$lookup` para mostrar la ficha de Keanu Reeves junto con los títulos de sus películas.
25. Usar `$setWindowFields` para calcular el acumulado de películas por año desde 1990.

### Actualizaciones y eliminación

26. Añadir a cada película un campo `decada`, calculado a partir de `year`, mediante un pipeline de actualización.
27. Para películas sin reparto, añadir `sinReparto: true`; para las que sí tienen reparto, añadir `nActores` con el tamaño del reparto.
28. Añadir el género `Clásico` a películas anteriores a 1930 sin duplicarlo y quitar `Silent` de películas estrenadas desde 2000.
29. Eliminar de todas las películas los campos `thumbnail`, `thumbnail width` y `thumbnail height`.
30. Eliminar películas que no tengan reparto ni géneros y confirmar cuántos documentos se eliminaron.

## Archivos y organización

- `query_1.json`: archivo vacío actualmente. Acuerden con el equipo qué archivo contendrá las consultas finales.
- Para comandos de MongoDB Shell, la guía contempla entregar scripts `.js` o `.txt`. Si se conserva un archivo `.json`, debe ser JSON válido; no se deben pegar comandos con comentarios como si fueran JSON.
- Numeren y comenten los ejercicios para relacionar cada consulta con la lista anterior. Para operaciones que modifican o eliminan documentos, indiquen claramente el punto correspondiente y validen el resultado.

## Evidencias para la entrega

Para cada requerimiento, incluyan la consulta o comando, una captura legible de la ejecución y una interpretación breve en el documento PDF final. En operaciones de escritura, actualización o eliminación, documenten también el resultado de la operación y la verificación solicitada.

## Trabajo colaborativo

Los compañeros responsables deben completar y ejecutar las consultas contra la colección de películas acordada. Confirmen la estructura de los documentos y los nombres reales de los campos antes de escribir los filtros y pipelines. Revisen especialmente las operaciones que modifican datos y eviten ejecutarlas sobre una colección compartida sin autorización y respaldo.
