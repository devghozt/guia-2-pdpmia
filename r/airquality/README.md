# Estructura de `r/`

`r/`  Contiene los scripts en R de los análisis exploratorios de `airquality` y `ChickWeight`, organizados por conjunto de datos y por etapa del análisis (ver estructura abajo). 

```
r/
├── airquality/
│   ├── 00_setup.R                  # datos, factor de meses, rutas y carga de functions/
│   ├── run_all.R                   # ejecuta en orden todas las fases disponibles
│   ├── fase_01_conocer_datos.R     # inspecciona la estructura y las variables
│   ├── fase_02_calidad_limpieza.R  # revisa faltantes y prepara datos limpios
│   ├── fase_03_resumen_numerico.R  # resume las variables globalmente y por mes
│   ├── fase_04_univariado.R        # explora la distribución de cada variable
│   ├── fase_05_atipicos.R          # identifica y analiza valores atípicos
│   ├── fase_06_bivariado.R         # estudia relaciones entre pares de variables
│   ├── fase_07_multivariado.R      # relaciona variables y aplica PCA
│   ├── fase_08_sensibilidad.R      # compara resultados bajo distintas decisiones
│   └── fase_09_conclusiones.R      # sintetiza hallazgos y limitaciones
├── chickweight/                    
├── functions/                      # Funciones reutilizables entre análisis
│   ├── export_plot.R               # create_dir() y export_plot()
│   ├── palette.R                   # Paleta de colores genérica
│   └── stats_helpers.R             # calculate_mode() y detect_outliers_iqr()
```

Cada script carga lo que necesita (`source()` con `here::here()`), por lo que se puede ejecutar de forma
independiente desde RStudio. Para correr todas las fases desde un solo punto, abre `r/r.Rproj` y ejecuta
`airquality/run_all.R`. El lanzador procesa en orden las nueve fases disponibles.    