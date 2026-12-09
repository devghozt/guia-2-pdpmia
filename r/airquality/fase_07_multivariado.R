# ======================================================================
# fase_07_multivariado.R  |  Actividad 1 (airquality)
# ======================================================================
# Fase 7. Análisis multivariado:
#   - temperatura, ozono y viento por mes
#   - correlación Temp-Ozone global y por mes
#   - PCA estandarizado de Ozone, Solar.R, Wind y Temp
# Exporta los gráficos a article/images/.../activity_1/phase_7/
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

if (!exists("airquality_raw_df")) {
  source(here::here("r", "airquality", "00_setup.R"))
}

# Fase 7. Análisis multivariado

## Fase 7.a. Temp, Ozone y Wind por mes

### Fase 7.a.1. Preparar las observaciones válidas para el gráfico
multivariate_plot_df <- airquality_raw_df[
  complete.cases(airquality_raw_df[, c("Temp", "Ozone", "Wind")]),
]

### Fase 7.a.2. Calcular las correlaciones global y por mes
temperature_ozone_df <- airquality_raw_df[
  complete.cases(airquality_raw_df[, c("Temp", "Ozone")]),
  c("Temp", "Ozone")
]
temperature_ozone_global_correlation <- cor(
  temperature_ozone_df$Temp,
  temperature_ozone_df$Ozone,
  method = "pearson"
)

temperature_ozone_monthly_correlations <- do.call(
  rbind,
  lapply(
    split(airquality_raw_df, airquality_raw_df$Month_abb, drop = TRUE),
    function(month_data) {
      valid_data <- month_data[
        complete.cases(month_data[, c("Temp", "Ozone")]),
        c("Temp", "Ozone")
      ]

      month_correlation <- if (
        nrow(valid_data) >= 2 &&
        sd(valid_data$Temp) > 0 &&
        sd(valid_data$Ozone) > 0
      ) {
        cor(valid_data$Temp, valid_data$Ozone, method = "pearson")
      } else {
        NA_real_
      }

      data.frame(
        month = as.character(unique(month_data$Month_abb)),
        n = nrow(valid_data),
        correlation = month_correlation,
        row.names = NULL
      )
    }
  )
)

temperature_ozone_correlation_comparison <- rbind(
  data.frame(
    month = "Global",
    n = nrow(temperature_ozone_df),
    correlation = temperature_ozone_global_correlation
  ),
  temperature_ozone_monthly_correlations
)

print(temperature_ozone_correlation_comparison)

monthly_sign_matches_global <- sign(
  temperature_ozone_monthly_correlations$correlation
) == sign(temperature_ozone_global_correlation)
cat(
  "¿Todas las correlaciones mensuales tienen el mismo signo que la global?: ",
  all(monthly_sign_matches_global, na.rm = TRUE),
  "\n",
  sep = ""
)
cat(
  "Rango de magnitudes mensuales de r: ",
  paste(
    round(
      range(
        abs(temperature_ozone_monthly_correlations$correlation),
        na.rm = TRUE
      ),
      3
    ),
    collapse = " - "
  ),
  "\n",
  sep = ""
)

### Fase 7.a.3. Función para graficar Temp, Ozone y Wind
plot_temperature_ozone_wind <- function() {
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)

  month_values <- as.character(multivariate_plot_df$Month_abb)
  point_colors <- unname(color_month_boxes[month_values])
  wind_range <- range(multivariate_plot_df$Wind)
  wind_span <- diff(wind_range)
  point_sizes <- if (wind_span > 0) {
    0.8 + 1.8 * (multivariate_plot_df$Wind - wind_range[1]) / wind_span
  } else {
    rep(1.7, nrow(multivariate_plot_df))
  }

  par(mar = c(5, 4.5, 4, 2))
  plot(
    multivariate_plot_df$Temp,
    multivariate_plot_df$Ozone,
    main = "Temperatura, ozono y viento por mes",
    xlab = "Temperatura (°F)",
    ylab = "Concentración de ozono",
    pch = 21,
    bg = adjustcolor(point_colors, alpha.f = 0.75),
    col = color_point_border,
    cex = point_sizes,
    xaxs = "r",
    yaxs = "r"
  )

  legend(
    "topleft",
    legend = names(color_month_boxes),
    col = color_month_boxes,
    pch = 21,
    pt.bg = color_month_boxes,
    title = "Mes",
    bty = "n",
    cex = 0.9
  )

  wind_legend_values <- as.numeric(
    quantile(multivariate_plot_df$Wind, probs = c(0, 0.5, 1))
  )
  wind_legend_sizes <- if (wind_span > 0) {
    0.8 + 1.8 * (wind_legend_values - wind_range[1]) / wind_span
  } else {
    rep(1.7, length(wind_legend_values))
  }
  legend(
    "bottomright",
    legend = format(round(wind_legend_values, 1), trim = TRUE),
    pch = 21,
    pt.cex = wind_legend_sizes,
    pt.bg = "gray75",
    col = color_point_border,
    title = "Wind",
    bty = "o",
    bg = "white",
    cex = 0.85
  )

  box(col = color_boxplot_border, lwd = 1.2)
}

### Fase 7.a.4. Visualizar y exportar el gráfico
plot_temperature_ozone_wind()

export_plot(
  plot_function = plot_temperature_ozone_wind,
  phase = "phase_7",
  filename = "temperature_ozone_wind_by_month"
)

### Fase 7.a.5. Interpretación de correlaciones y valores altos de ozono
# Compare el signo y la magnitud de las correlaciones mensuales con la
# global en temperature_ozone_correlation_comparison. La mezcla de meses
# puede modificar la correlación global porque cada mes tiene distintos
# rangos de temperatura y niveles medios de ozono; una asociación global
# no necesariamente describe la relación dentro de cada mes.
#
# En el gráfico, los valores altos de ozono se observan principalmente
# en observaciones cálidas, especialmente en julio y agosto. Los puntos
# de mayor tamaño representan mayor viento; compare su distribución en
# los niveles altos de ozono para interpretar la asociación conjunta.


## Fase 7.b. Análisis de componentes principales

### Fase 7.b.1. Preparar variables y excluir filas incompletas
pca_variables <- c("Ozone", "Solar.R", "Wind", "Temp")
pca_valid_rows <- complete.cases(airquality_raw_df[, pca_variables])
pca_input_df <- airquality_raw_df[pca_valid_rows, pca_variables]
pca_months <- droplevels(airquality_raw_df$Month_abb[pca_valid_rows])

### Fase 7.b.2. Ajustar el PCA con variables estandarizadas
# La estandarización centra cada variable y la divide por su desviación
# estándar. Así, las diferencias de escala y unidades no dominan el PCA.
airquality_pca <- prcomp(
  pca_input_df,
  center = TRUE,
  scale. = TRUE
)

### Fase 7.b.3. Varianza explicada y cargas de los componentes
pca_variance <- airquality_pca$sdev^2
pca_variance_summary <- data.frame(
  component = paste0("PC", seq_along(pca_variance)),
  variance = pca_variance,
  proportion = pca_variance / sum(pca_variance),
  cumulative_proportion = cumsum(pca_variance / sum(pca_variance))
)
pca_variance_summary$explained_percent <- 100 * pca_variance_summary$proportion
pca_variance_summary$cumulative_percent <-
  100 * pca_variance_summary$cumulative_proportion

print(pca_variance_summary)
print(round(airquality_pca$rotation, 3))
cat(
  sprintf(
    "PC1 y PC2 explican conjuntamente %.1f%% de la varianza.\n",
    sum(pca_variance_summary$explained_percent[1:2])
  )
)
pc1_loadings <- airquality_pca$rotation[, 1]
cat(
  "PC1 en sentido positivo: ",
  paste(names(pc1_loadings)[pc1_loadings > 0], collapse = ", "),
  "; en sentido negativo: ",
  paste(names(pc1_loadings)[pc1_loadings < 0], collapse = ", "),
  ".\n",
  sep = ""
)
print(
  aggregate(
    data.frame(
      PC1 = airquality_pca$x[, 1],
      PC2 = airquality_pca$x[, 2]
    ),
    by = list(month = pca_months),
    FUN = mean
  )
)

### Fase 7.b.4. Función para graficar PC1 y PC2 por mes
plot_airquality_pca <- function() {
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)

  pca_scores <- airquality_pca$x
  point_colors <- unname(color_month_boxes[as.character(pca_months)])
  pc1_percent <- 100 * pca_variance_summary$proportion[1]
  pc2_percent <- 100 * pca_variance_summary$proportion[2]

  par(mar = c(5, 4.5, 4, 2))
  plot(
    pca_scores[, 1],
    pca_scores[, 2],
    main = "PCA de variables meteorológicas por mes",
    xlab = sprintf("PC1 (%.1f%%)", pc1_percent),
    ylab = sprintf("PC2 (%.1f%%)", pc2_percent),
    pch = 21,
    bg = adjustcolor(point_colors, alpha.f = 0.75),
    col = color_point_border,
    xaxs = "r",
    yaxs = "r"
  )
  abline(h = 0, v = 0, col = "gray75", lty = 2)

  legend(
    "topright",
    legend = names(color_month_boxes),
    col = color_month_boxes,
    pch = 21,
    pt.bg = color_month_boxes,
    title = "Mes",
    bty = "n",
    cex = 0.9
  )
  box(col = color_boxplot_border, lwd = 1.2)
}

### Fase 7.b.5. Visualizar y exportar el gráfico
plot_airquality_pca()

export_plot(
  plot_function = plot_airquality_pca,
  phase = "phase_7",
  filename = "pca_pc1_pc2_by_month"
)

### Fase 7.b.6. Interpretación del PCA
# La suma de explained_percent para PC1 y PC2 indica la proporción de
# variabilidad resumida en el plano. Interprete PC1 inspeccionando los
# signos y magnitudes de las cargas impresas: variables con cargas de
# igual signo contribuyen en la misma dirección y las de signo opuesto
# contrastan entre sí. En el gráfico, un agrupamiento parcial por mes
# indicaría perfiles meteorológicos mensuales distintos; el solapamiento
# muestra que los meses no quedan completamente separados por estos dos
# componentes. PCA describe estructura y asociación, no causalidad.
