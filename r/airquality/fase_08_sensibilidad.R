# ======================================================================
# fase_08_sensibilidad.R | Actividad 1 (airquality)
# ======================================================================
# Fase 8. Sensibilidad de la correlación Temp-Ozone:
#   - pares disponibles frente a casos completos en las cuatro variables
#   - conservación frente a exclusión de atípicos de Ozone
#   - comparación de Pearson y Spearman
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

if (!exists("airquality_raw_df") || !exists("color_month_boxes")) {
  setup_file <- here::here("airquality", "00_setup.R")
  if (!file.exists(setup_file)) {
    stop("No se encontró airquality/00_setup.R. Abre r/r.Rproj en RStudio.")
  }
  source(setup_file, local = .GlobalEnv)
}

if (!exists("export_plot", mode = "function")) {
  source(here::here("functions", "export_plot.R"), local = .GlobalEnv)
}

airquality_sensitivity_variables <- c("Ozone", "Solar.R", "Wind", "Temp")

airquality_sensitivity_pairs <- airquality_raw_df[
  complete.cases(airquality_raw_df[, c("Temp", "Ozone")]),
  c("Temp", "Ozone"),
  drop = FALSE
]

airquality_sensitivity_complete <- airquality_raw_df[
  complete.cases(airquality_raw_df[, airquality_sensitivity_variables]),
  airquality_sensitivity_variables,
  drop = FALSE
]

if (nrow(airquality_sensitivity_pairs) < 3L) {
  stop("No hay suficientes pares completos de Temp y Ozone para comparar.")
}

airquality_sensitivity_cor <- function(data, method = "pearson") {
  if (
    nrow(data) < 3L ||
    length(unique(data$Temp)) < 2L ||
    length(unique(data$Ozone)) < 2L
  ) {
    return(NA_real_)
  }

  unname(cor(data$Temp, data$Ozone, method = method))
}

airquality_ozone_quartiles <- quantile(
  airquality_sensitivity_pairs$Ozone,
  probs = c(0.25, 0.75),
  names = FALSE
)
airquality_ozone_iqr <- diff(airquality_ozone_quartiles)
airquality_ozone_lower_fence <-
  airquality_ozone_quartiles[1] - 1.5 * airquality_ozone_iqr
airquality_ozone_upper_fence <-
  airquality_ozone_quartiles[2] + 1.5 * airquality_ozone_iqr

airquality_ozone_outlier_flags <-
  airquality_sensitivity_pairs$Ozone < airquality_ozone_lower_fence |
  airquality_sensitivity_pairs$Ozone > airquality_ozone_upper_fence

airquality_sensitivity_without_outliers <-
  airquality_sensitivity_pairs[!airquality_ozone_outlier_flags, , drop = FALSE]

airquality_sensitivity_baseline <- airquality_sensitivity_cor(
  airquality_sensitivity_pairs,
  method = "pearson"
)

sensitivity_correlation_summary <- data.frame(
  scenario = c(
    "Pares Temp-Ozone (Pearson)",
    "Casos completos en 4 variables (Pearson)",
    "Sin atípicos de Ozone (Pearson)",
    "Pares Temp-Ozone (Spearman)"
  ),
  method = c("Pearson", "Pearson", "Pearson", "Spearman"),
  n = c(
    nrow(airquality_sensitivity_pairs),
    nrow(airquality_sensitivity_complete),
    nrow(airquality_sensitivity_without_outliers),
    nrow(airquality_sensitivity_pairs)
  ),
  correlation = c(
    airquality_sensitivity_baseline,
    airquality_sensitivity_cor(
      airquality_sensitivity_complete,
      method = "pearson"
    ),
    airquality_sensitivity_cor(
      airquality_sensitivity_without_outliers,
      method = "pearson"
    ),
    airquality_sensitivity_cor(
      airquality_sensitivity_pairs,
      method = "spearman"
    )
  ),
  stringsAsFactors = FALSE
)

sensitivity_correlation_summary$delta_vs_pairwise_pearson <-
  sensitivity_correlation_summary$correlation -
  airquality_sensitivity_baseline

airquality_sensitivity_sample_summary <- data.frame(
  scenario = c(
    "Pares disponibles para Temp-Ozone",
    "Casos completos en las cuatro variables",
    "Pares sin atípicos de Ozone"
  ),
  n = c(
    nrow(airquality_sensitivity_pairs),
    nrow(airquality_sensitivity_complete),
    nrow(airquality_sensitivity_without_outliers)
  ),
  percent_of_original = 100 * c(
    nrow(airquality_sensitivity_pairs),
    nrow(airquality_sensitivity_complete),
    nrow(airquality_sensitivity_without_outliers)
  ) / nrow(airquality_raw_df),
  row.names = NULL
)

cat("Comparación de correlaciones Temp-Ozone:\n")
print(sensitivity_correlation_summary, row.names = FALSE)
cat("\nTamaño de muestra por escenario:\n")
print(airquality_sensitivity_sample_summary, row.names = FALSE)
cat(
  sprintf(
    "\nLímites de Tukey para Ozone: %.2f a %.2f; atípicos identificados: %d.\n",
    airquality_ozone_lower_fence,
    airquality_ozone_upper_fence,
    sum(airquality_ozone_outlier_flags)
  )
)

plot_sensitivity_correlations <- function() {
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)

  labels <- c("Pearson\npares", "Pearson\n4 variables",
              "Pearson\nsin atípicos", "Spearman\npares")
  values <- sensitivity_correlation_summary$correlation
  positions <- seq_along(values)

  par(mar = c(6, 4.5, 4, 2))
  plot(
    positions,
    values,
    type = "n",
    xaxt = "n",
    ylim = c(-1, 1),
    xlab = "",
    ylab = "Correlación",
    main = "Sensibilidad de la relación Temp-Ozone"
  )
  axis(1, at = positions, labels = labels, las = 1)
  abline(h = 0, col = "gray60", lty = 2)
  abline(
    h = airquality_sensitivity_baseline,
    col = "gray40",
    lty = 3
  )
  points(positions, values, pch = 19, cex = 1.2, col = "steelblue4")
  text(
    positions,
    values,
    labels = sprintf("%.3f", values),
    pos = ifelse(values >= 0, 3, 1),
    cex = 0.85
  )
  box()
}

plot_sensitivity_correlations()

export_plot(
  plot_function = plot_sensitivity_correlations,
  phase = "phase_8",
  filename = "temperature_ozone_sensitivity"
)
