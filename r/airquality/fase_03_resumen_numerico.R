# ======================================================================
# fase_03_resumen_numerico.R  |  Actividad 1 (airquality)
# ======================================================================
# Fase 3. Resumen estadístico numérico (global y por mes).
# Requiere: fase_02_calidad_limpieza.R
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

if (!exists("airquality_clean_df")) {
  source(here::here("r", "airquality", "fase_02_calidad_limpieza.R"))
}

# Fase 3. Resumen estadistico numerico 

## Fase 3.a. Construccion de la tabla 

### Fase 3.a.1. Seleccion de columnas que representan datos numericos
numeric_cols <- intersect(
  c("Ozone", "Solar.R", "Wind", "Temp"),
  names(airquality_clean_df)
)

### Fase 3.a.2. Construcción del DataFrame que representa 1 resumen
### estadistico del DataFrame, con su media, mediana, varianza, desviacion estandar, etc.
airquality_clean_statistic_summary <- data.frame(
  variable  = numeric_cols,
  mean      = sapply(airquality_clean_df[numeric_cols], mean),
  median    = sapply(airquality_clean_df[numeric_cols], median),
  var       = sapply(airquality_clean_df[numeric_cols], var),
  sd        = sapply(airquality_clean_df[numeric_cols], sd),
  cv_pct    = sapply(airquality_clean_df[numeric_cols], function(x) (sd(x)/mean(x))*100),
  min       = sapply(airquality_clean_df[numeric_cols], min),
  q1        = sapply(airquality_clean_df[numeric_cols], quantile, probs = 0.25),
  q3        = sapply(airquality_clean_df[numeric_cols], quantile, probs = 0.75),
  max       = sapply(airquality_clean_df[numeric_cols], max),
  iqr       = sapply(airquality_clean_df[numeric_cols], IQR),
  row.names =  NULL
)

print(airquality_clean_statistic_summary)


### Fase 3.a.3. Identificación de la variable con mayor CV
highest_cv_variable <- airquality_clean_statistic_summary[
  which.max(airquality_clean_statistic_summary$cv_pct),
]
 
print(highest_cv_variable) 

### Fase 3.a.4. Interpretación del Resumen Estadístico

# La media y la mediana permiten analizar la tendencia central
# de las variables. Las diferencias entre ambas pueden indicar
# posibles asimetrías en la distribución de los datos.

# La desviación estándar y el rango intercuartílico permiten
# identificar la dispersión de las observaciones.

# El coeficiente de variación permite comparar la variabilidad
# relativa de las variables, independientemente de sus escalas
# y unidades de medida.

# La variable con el mayor CV presenta la mayor variabilidad
# relativa respecto a su media. La cual es Ozono.

## Fase 3.b. Estadisticas descriptivas por mes
### (calculate_mode() se define en functions/stats_helpers.R)

### Fase 3.b.2. Selección de variables para el análisis mensual
monthly_numeric_cols <- c("Ozone", "Temp", "Wind")

### Fase 3.b.3. Construcción del resumen estadístico por mes
airquality_monthly_summary <- do.call(
  rbind,
  lapply(
    split(
      airquality_raw_df,
      airquality_raw_df$Month_abb,
      drop = TRUE
    ),
    function(month_data) {
      data.frame(
        month = rep(as.character(unique(month_data$Month_abb)),
                    length(monthly_numeric_cols)),
        variable = monthly_numeric_cols,
        mean = sapply(
          month_data[monthly_numeric_cols],
          mean,
          na.rm = TRUE
        ),
        median = sapply(
          month_data[monthly_numeric_cols],
          median,
          na.rm = TRUE
        ),
        mode = sapply(
          month_data[monthly_numeric_cols],
          calculate_mode
        ),
        row.names = NULL
      )
    }
  )
)

print(airquality_monthly_summary)

### Fase 3.b.4. Identificación de meses con mayor y menor temperatura media

temperature_summary <- subset(
  airquality_monthly_summary,
  variable == "Temp"
)

warmest_month <- temperature_summary[
  which.max(temperature_summary$mean),
]

coolest_month <- temperature_summary[
  which.min(temperature_summary$mean),
]

print(warmest_month)
print(coolest_month)

### Fase 3.b.5. Comparación de variables entre meses cálidos y frescos

month_comparison <- subset(
  airquality_monthly_summary,
  month %in% c(warmest_month$month, coolest_month$month)
)

print(month_comparison)

### Fase 3.b.6. Interpretación de los resultados

# La temperatura presenta un incremento desde mayo hasta julio,
# alcanzando su valor medio más alto en agosto con 83.97 °F.
# Por el contrario, mayo registra la temperatura media más baja,
# con 65.55 °F. En septiembre se observa una disminución,
# alcanzando una media de 76.90 °F.

# Respecto al ozono, agosto presenta la mayor concentración media,
# con 59.96, seguido de julio con 59.12. Mayo registra la menor
# concentración media, con 23.62. Se observa un incremento
# considerable entre junio y julio, seguido de una disminución
# durante septiembre.

# En cuanto al viento, mayo presenta la mayor velocidad media,
# con 11.62, mientras que agosto registra la menor, con 8.79.
# Durante julio y agosto se observan velocidades medias inferiores
# a las de mayo, junio y septiembre.

# Al comparar las tres variables, se identifica que julio y agosto
# presentan temperaturas y concentraciones medias de ozono más
# elevadas, junto con velocidades medias del viento más bajas.
# Este comportamiento sugiere una posible asociación entre las
# condiciones meteorológicas y la concentración de ozono.
# Sin embargo, estos resultados descriptivos no permiten establecer
# una relación causal entre las variables.
