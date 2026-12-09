# Actividades 2.4.1 y 2.4.2 — Análisis exploratorio de datos en R

Esta carpeta organiza las actividades de análisis exploratorio de datos (EDA) de la Guía de Aprendizaje N.º 2. Cada conjunto de datos tiene su propia carpeta y README. Las funciones compartidas se mantienen en `functions/`.

## Actividad 2.4.1 — EDA con `airquality`

Analiza las mediciones de calidad del aire de Nueva York y sus relaciones con el mes y las condiciones meteorológicas. El desarrollo está en [`airquality/`](airquality/README.md).

### Fases

1. Conocer los datos, sus variables y estructura.
2. Revisar la calidad de los datos y tratar valores faltantes.
3. Calcular resúmenes numéricos.
4. Explorar las distribuciones de las variables.
5. Detectar y analizar valores atípicos.
6. Examinar relaciones bivariadas.
7. Realizar análisis multivariado: gráfico de Ozone frente a Temp con tamaño según Wind, correlaciones mensuales y PCA estandarizado.
8. Evaluar la sensibilidad de los resultados.
9. Presentar conclusiones.

Las fases 1–7 tienen scripts disponibles. Las fases 8 y 9 están pendientes.

## Actividad 2.4.2 — EDA con `ChickWeight`

Analiza las mediciones repetidas de peso de pollitos según el tiempo y la dieta. La carpeta de trabajo es [`chickweight/`](chickweight/); sus scripts están pendientes de desarrollo.

### Fases

1. Inspeccionar la estructura de `ChickWeight` y plantear la pregunta del análisis.
2. Revisar faltantes, duplicados, mediciones por pollito y trayectorias incompletas; describir la deserción por dieta.
3. Resumir el peso global y por dieta.
4. Explorar distribuciones con histogramas, gráficos Q-Q, coeficientes de variación por día y diagramas de caja.
5. Detectar valores atípicos con el criterio de Tukey, globalmente y por dieta, e identificar los pollitos implicados.
6. Analizar asociaciones entre mediciones de peso teniendo presente que son datos repetidos por individuo.
7. Comparar trayectorias de crecimiento por tiempo y dieta, y realizar PCA con pesos de los días 0, 8, 14 y 21 en pollitos con observaciones completas.
8. Evaluar la sensibilidad de las conclusiones a la selección de pollitos y mediciones, comparando la muestra completa con subconjuntos, incluido el día 21.
9. Formular al menos cuatro conclusiones respaldadas por resultados y señalar limitaciones.

La guía contempla los objetos `pollitos`, `pl`, `d21` y el resumen `por pollito`. Al implementarlos, documenta qué observaciones incluye cada objeto y aplica el subconjunto indicado en cada fase; no intercambies muestras completas y parciales sin explicarlo.

## Funciones compartidas

[`functions/`](functions/) contiene helpers reutilizables para exportar gráficos, aplicar paletas y calcular estadísticas. Los análisis específicos y sus instrucciones de ejecución se documentan en el README de cada actividad.

## Evidencias para la entrega

Para cada fase, conserva los resultados gráficos o tabulares que solicite la guía y redacta una interpretación vinculada a la pregunta del análisis. Integra las evidencias en el documento final según las indicaciones del curso.
