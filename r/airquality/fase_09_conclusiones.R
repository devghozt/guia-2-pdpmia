# ======================================================================
# fase_09_conclusiones.R | Actividad 1 (airquality)
# ======================================================================
# Fase 9. Síntesis de resultados y conclusiones del EDA.
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

if (!exists("airquality_raw_df") || !exists("color_month_boxes")) {
  setup_file <- here::here("airquality", "00_setup.R")
  if (!file.exists(setup_file)) {
    stop("No se encontró airquality/00_setup.R. Abre r/r.Rproj en RStudio.")
  }
  source(setup_file, local = .GlobalEnv)
}

if (
  !exists("pca_variance_summary") ||
  !exists("temperature_ozone_global_correlation")
) {
  source(
    here::here("airquality", "fase_07_multivariado.R"),
    local = .GlobalEnv
  )
}

if (!exists("sensitivity_correlation_summary")) {
  source(
    here::here("airquality", "fase_08_sensibilidad.R"),
    local = .GlobalEnv
  )
}

airquality_month_groups <- split(
  airquality_raw_df,
  airquality_raw_df$Month_abb,
  drop = TRUE
)

airquality_conclusion_monthly_summary <- do.call(
  rbind,
  lapply(airquality_month_groups, function(month_data) {
    data.frame(
      month = as.character(unique(month_data$Month_abb)),
      mean_ozone = mean(month_data$Ozone, na.rm = TRUE),
      mean_temp = mean(month_data$Temp, na.rm = TRUE),
      row.names = NULL
    )
  })
)

airquality_highest_ozone_month <- airquality_conclusion_monthly_summary[
  which.max(airquality_conclusion_monthly_summary$mean_ozone),
]
airquality_highest_temperature_month <-
  airquality_conclusion_monthly_summary[
    which.max(airquality_conclusion_monthly_summary$mean_temp),
  ]

airquality_spearman_row <- sensitivity_correlation_summary[
  sensitivity_correlation_summary$method == "Spearman",
]
airquality_complete_case_row <- sensitivity_correlation_summary[
  sensitivity_correlation_summary$scenario ==
    "Casos completos en 4 variables (Pearson)",
]
airquality_no_outlier_row <- sensitivity_correlation_summary[
  sensitivity_correlation_summary$scenario ==
    "Sin atípicos de Ozone (Pearson)",
]

airquality_pc1_loadings <- airquality_pca$rotation[, 1]
airquality_pc1_top_indices <- order(
  abs(airquality_pc1_loadings),
  decreasing = TRUE
)[seq_len(min(2L, length(airquality_pc1_loadings)))]
airquality_pc1_top_loadings <- paste(
  sprintf(
    "%s (%+.2f)",
    names(airquality_pc1_loadings)[airquality_pc1_top_indices],
    airquality_pc1_loadings[airquality_pc1_top_indices]
  ),
  collapse = ", "
)

airquality_pc12_explained_percent <- sum(
  pca_variance_summary$explained_percent[1:2]
)
airquality_ozone_missing_count <- sum(is.na(airquality_raw_df$Ozone))
airquality_ozone_missing_percent <-
  100 * airquality_ozone_missing_count / nrow(airquality_raw_df)

airquality_pairwise_n <- airquality_sensitivity_sample_summary$n[
  airquality_sensitivity_sample_summary$scenario ==
    "Pares disponibles para Temp-Ozone"
]
airquality_pca_n <- nrow(airquality_pca$x)

airquality_conclusions <- c(
  sprintf(
    paste0(
      "1. Ozone tiene %d valores faltantes (%.1f%% de %d filas). ",
      "La correlación Temp-Ozone usa %d pares y el PCA %d casos completos."
    ),
    airquality_ozone_missing_count,
    airquality_ozone_missing_percent,
    nrow(airquality_raw_df),
    airquality_pairwise_n,
    airquality_pca_n
  ),
  sprintf(
    paste0(
      "2. La mayor media mensual de Ozone aparece en %s (%.2f); ",
      "la mayor media de Temp aparece en %s (%.2f °F)."
    ),
    airquality_highest_ozone_month$month,
    airquality_highest_ozone_month$mean_ozone,
    airquality_highest_temperature_month$month,
    airquality_highest_temperature_month$mean_temp
  ),
  sprintf(
    paste0(
      "3. La correlación global de Pearson entre Temp y Ozone es %.3f; ",
      "la de Spearman es %.3f. Son asociaciones y no demuestran causalidad."
    ),
    temperature_ozone_global_correlation,
    airquality_spearman_row$correlation
  ),
  sprintf(
    paste0(
      "4. Frente a Pearson con pares disponibles, el cambio es %.3f ",
      "al exigir casos completos en las cuatro variables y %.3f ",
      "al excluir los atípicos de Ozone según Tukey."
    ),
    airquality_complete_case_row$delta_vs_pairwise_pearson,
    airquality_no_outlier_row$delta_vs_pairwise_pearson
  ),
  sprintf(
    paste0(
      "5. PC1 y PC2 explican conjuntamente %.1f%% de la varianza; ",
      "las mayores cargas absolutas de PC1 son %s."
    ),
    airquality_pc12_explained_percent,
    airquality_pc1_top_loadings
  ),
  paste0(
    "6. Los resultados describen observaciones de mayo a septiembre de 1973. ",
    "Los datos faltantes, la selección de casos y los valores extremos ",
    "deben considerarse al generalizar; el análisis observacional no ",
    "permite atribuir causalidad."
  )
)

cat("Conclusiones del análisis de airquality:\n")
cat(paste(airquality_conclusions, collapse = "\n"), "\n")
