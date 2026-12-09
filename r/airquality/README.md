`r/`  Contiene los scripts en R de los análisis exploratorios de `airquality` y `ChickWeight`, organizados por conjunto de datos y por etapa del análisis (ver estructura abajo). 

### Estructura de `r/`

```
r/
├── airquality/
│   ├── 00_setup.R                  # datos, factor de meses, rutas y carga de functions/
│   ├── run_all.R                   # ejecuta en orden todas las fases disponibles
│   ├── fase_01_conocer_datos.R
│   ├── fase_02_calidad_limpieza.R
│   ├── fase_03_resumen_numerico.R
│   ├── fase_04_univariado.R        
│   ├── fase_05_atipicos.R
│   ├── fase_06_bivariado.R
│   ├── fase_07_multivariado.R
│   ├── fase_08_sensibilidad.R      # pendiente
│   └── fase_09_conclusiones.R      # pendiente
├── chickweight/                    
├── functions/                      # Funciones reutilizables entre análisis
│   ├── export_plot.R               # create_dir() y export_plot()
│   ├── palette.R                   # Paleta de colores genérica
│   └── stats_helpers.R             # calculate_mode() y detect_outliers_iqr()
```


Cada script carga lo que necesita (`source()` con `here::here()`), por lo que se puede ejecutar de forma
independiente desde RStudio. Para correr todas las fases desde un solo punto, abre `r/r.Rproj` y ejecuta
`airquality/run_all.R`. El lanzador procesa las fases 1–7 en orden y omitirá 8–9 con un aviso hasta que
sus scripts estén creados.
