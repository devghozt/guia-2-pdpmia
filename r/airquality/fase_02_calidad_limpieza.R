# ======================================================================
# fase_02_calidad_limpieza.R  |  Actividad 1 (airquality)
# ======================================================================
# Fase 2. Calidad y limpieza: faltantes, duplicados y copia limpia.
# Requiere: fase_01_conocer_datos.R
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

if (!exists("airquality_raw_summary_df")) {
  source(here::here("r", "airquality", "fase_01_conocer_datos.R"))
}

# Fase 2. Calidad y limpieza de los datos

## Fase 2.a. Modificar DataFrame ya creado para calcular la proporción de los datos.

### Fase 2.a.1. Calcular el Porcentaje de Valores Faltantes
airquality_raw_summary_df$pct_miss <- colMeans(is.na(airquality_raw_df)) * 100

### Fase 2.a.2. Calcular cantidad de Filas que tienen valores Faltantes
airquality_rows_with_missing <- sum(!complete.cases(airquality_raw_df))
print(airquality_rows_with_missing)

### Fase 2.a.3. Ver Cantidad de Filas con valores Duplicados
airquality_rows_duplicated <- sum(duplicated(airquality_raw_df))
print(airquality_rows_duplicated)

## Fase 2.b.Crear 1 copia limpia de los Datos

### Fase 2.b.1. Creación del dataset limpio
airquality_clean_df <- na.omit(airquality_raw_df)
dim(airquality_clean_df)

### Fase 2.b.2. Calculo de Filas eliminadas
removed_rows_count <- (nrow(airquality_raw_df) - nrow(airquality_clean_df))
print(removed_rows_count)

### Fase 2.b.3. Porcentaje de Filas perdidas
removed_rows_pct <- (
  removed_rows_count / nrow(airquality_raw_df)
) * 100
print(removed_rows_pct)

### Conclusiones de la Fase 2.b.
#### Se perdio 1 gran porcentaje de valores del dataset, siendo del 27.45%
#### Y se quitaron 42 filas en total, siendo 1 cantidad bastante grande para limpiar el dataset
#### Pero requiriendo hacer 1 analisis EDA no es buena idea dejar valores tan grandes a la variable 
#### mas afectada como Ozone, con 37 valores faltantes, dificil para imputar datos.
