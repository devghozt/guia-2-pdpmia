# ======================================================================
# fase_01_conocer_datos.R  |  Actividad 1 (airquality)
# ======================================================================
# Fase 1. Conocer los datos: inspección, tipos, NA y pregunta guía.
# Requiere: 00_setup.R
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

if (!exists("airquality_raw_df")) {
  source(here::here("r", "airquality", "00_setup.R"))
}

# Fase 1. Conocer los Datos

## Fase 1.a. Inspeccionar Datos

### Fase 1.a.1. Visualizar primeros 5 Datos 
### del DataFrame para entender el dataset
head(airquality_raw_df, 5)

### Fase 1.a.2. Visualizar ultimos 5 Datos
### del DataFrame para entender el dataset
tail(airquality_raw_df, 5)

### Fase 1.a.3. Ver información del dataset

#### Fase 1.a.3.1. Dimensiones del dataset
dim(airquality_raw_df)

#### Fase 1.a.3.2. Estructura de datos de las
#### variables del dataset
airquality_dictionary <- lapply(airquality_raw_df, class)
airquality_dictionary

#### Fase 1.a.3.3. Resumen Estadistico 
#### Simple del dataset
print(summary(airquality_raw_df))

### Fase 1.a.4. Resumen basico del Dataset
airquality_raw_summary_df <- data.frame(
  variable = names(airquality_raw_df),
  type = sapply(airquality_raw_df, function(x) class (x)),
  n_miss = sapply(airquality_raw_df, function(x) sum(is.na(x))),
  row.names = NULL
)

print(airquality_raw_summary_df)

## Fase 1.b. Definimos la pregunta guía.
### ¿El mes afecta el nivel de calidad del aire, o afecta más la temperatura,
### nivel de ozono y radiacion solar?
