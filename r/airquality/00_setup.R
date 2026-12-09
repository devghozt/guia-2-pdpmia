# ======================================================================
# 00_setup.R  |  Actividad 1 (airquality)
# ======================================================================
# Fase 0. Setup de la estación de trabajo:
#   - importación de datos y factor de meses
#   - carga de funciones reutilizables (r/functions/)
#   - directorio de salida de imágenes y colores propios de airquality
#
# Lo cargan automáticamente todos los scripts fase_XX_*.R
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

source(here::here("functions", "export_plot.R"))    # create_dir(), export_plot()
source(here::here("functions", "palette.R"))        # colores genéricos
source(here::here("functions", "stats_helpers.R"))  # calculate_mode(), detect_outliers_iqr()

# Fase 0. Setup de la WorkStation

## Fase 0.1. Importación de Datos
airquality_raw_df <- airquality

## Fase 0.2 Creación del Factor de Meses en el DataFrame
airquality_raw_df$Month_abb <- factor(
  airquality_raw_df$Month,
  levels = 1:12,
  labels = month.abb
)

## Fase 0.3. Directorio para almacenar las imágenes del artículo
activity_dir <- here::here(
  "..", "article", "images", "knowledge_transfer_activities", "activity_1"
)

## Fase 0.4. Colores propios de airquality
color_month_boxes <- c(             # un color por mes
  May = "#00c3ff",
  Jun = "#9d03ff",
  Jul = "#ff6b35",
  Aug = "#ffbe0b",
  Sep = "#2ec4b6"
)

color_variable_boxes <- c(          # un color por variable
  Ozone   = "#00c3ff",
  Solar.R = "#ffbe0b",
  Wind    = "#2ec4b6",
  Temp    = "#ff6b35"
)
