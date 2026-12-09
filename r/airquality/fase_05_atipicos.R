# ======================================================================
# fase_05_atipicos.R  |  Actividad 1 (airquality)
# ======================================================================
# Fase 5. Valores atípicos (regla de Tukey 1.5 x IQR).
# Exporta el gráfico a article/images/.../activity_1/phase_5/
# Requiere: fase_04_univariado.R (usa monthly_ozone y common_breaks)
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

if (!exists("monthly_ozone")) {
  source(here::here("r", "airquality", "fase_04_univariado.R"))
}

# Fase 5. Valores atípicos (regla de Tukey)

## Fase 5.a. Calcular 
### (detect_outliers_iqr() se define en functions/stats_helpers.R)

### Fase 5.a.2. Atípicos por variable numérica (nivel global)
global_outliers <- do.call(
  rbind,
  lapply(numeric_cols, function(variable) {
    cbind(
      variable = variable,
      detect_outliers_iqr(airquality_raw_df[[variable]])
    )
  })
)

print(global_outliers)

### Fase 5.a.3 Calcular valores atípicos por mes
monthly_outliers <- do.call(
  rbind,
  lapply(names(monthly_ozone), function(month) {
    cbind(
      month = month,
      detect_outliers_iqr(monthly_ozone[[month]])
    )
  })
)

print(monthly_outliers)


## Fase 5.b. Visualización de valores atipicos

### Fase 5.b.1. Función para graficar los valores atípicos por mes
plot_ozone_outliers_monthly <- function() {
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)
  
  par(mar = c(5, 4, 4, 2))
  
  boxplot(
    monthly_ozone,
    main = "Valores atípicos de Ozono por mes",
    xlab = "Mes",
    ylab = "Concentración de Ozono",
    col = color_month_boxes[names(monthly_ozone)],
    border = color_boxplot_border,
    outline = TRUE,
    ylim = range(common_breaks),
    las = 1
  )
  
  box()
}

### Fase 5.b.2. Visualizar y exportar el gráfico
plot_ozone_outliers_monthly()

export_plot(
  plot_function = plot_ozone_outliers_monthly,
  phase = "phase_5",
  filename = "ozone_outliers_monthly"
)


### Fase 5.b.3. Construir la fecha de cada observación
airquality_dates_df <- airquality_raw_df

airquality_dates_df$Day <- ave(
  seq_len(nrow(airquality_dates_df)),
  airquality_dates_df$Month,
  FUN = seq_along
)

### Fase 5.b.4. Identificar el registro con mayor concentración de Ozone
max_ozone_index <- which.max(airquality_dates_df$Ozone)

max_ozone_record <- airquality_dates_df[
  max_ozone_index,
  c("Month_abb", "Day", "Ozone", "Solar.R", "Wind", "Temp")
]

print(max_ozone_record)


### Fase 5.b.5. Análisis del valor máximo de Ozone

# El valor máximo de Ozone es 168, registrado el 25 de agosto.
# Esta observación es identificada como un valor atípico mediante
# la regla de Tukey (1.5 x IQR).

# Al revisar las condiciones meteorológicas del mismo día,
# se encuentra una radiación solar de 238, una velocidad del
# viento de 3.4 y una temperatura de 81 °F.

# Estas condiciones son compatibles con procesos de formación
# y acumulación de ozono troposférico, especialmente por la
# presencia de radiación solar y una baja velocidad del viento.

# Aunque el registro se encuentra alejado del comportamiento
# central de la distribución, no existe evidencia suficiente
# para clasificarlo como un error de medición.

# Por esta razón, se decide conservar el valor atípico,
# ya que podría representar un episodio real de elevada
# concentración de ozono y su eliminación podría reducir
# información relevante para el análisis ambiental.
