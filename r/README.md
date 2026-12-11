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

El lanzador ejecuta en orden las nueve fases disponibles.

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

## Ejecución en RStudio

Abre el proyecto [r.Rproj](r.Rproj) en RStudio antes de ejecutar cualquiera de los análisis. Así, `here` encontrará las carpetas y funciones del proyecto correctamente.

Ejecuta una vez el instalador para comprobar e instalar el único paquete externo requerido (`here`):

```r
source("install_dependencies.R")
```

### `airquality`

El análisis sí tiene un lanzador. Desde la raíz del proyecto `r/`, ejecuta en la consola:

```r
source("airquality/run_all.R")
```

También puedes abrir `airquality/run_all.R` desde el panel **Files** de RStudio y pulsar **Source**. El lanzador inicializa el análisis y ejecuta las nueve fases en orden. Las figuras se guardan en la ruta de evidencias configurada para la actividad.

### `ChickWeight`

El análisis todavía no tiene scripts ni un `run_all.R` dentro de `chickweight/`, por lo que aún no se puede ejecutar el flujo de la actividad. El conjunto de datos está incluido en R y se puede cargar en la consola con:

```r
data("ChickWeight", package = "datasets")
```

Cuando se desarrollen sus fases y el lanzador, se podrá ejecutar desde la raíz del proyecto con `source("chickweight/run_all.R")`. Hasta entonces, el comando solo es una instrucción prevista y el archivo debe crearse antes de usarlo.
