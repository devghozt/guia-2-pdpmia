# ======================================================================
# stats_helpers.R
# ======================================================================
# Funciones estadísticas reutilizables entre análisis.
# ======================================================================

## Función estadística de la moda (devuelve texto; admite empates)
calculate_mode <- function(x) {
  x <- x[!is.na(x)]
  
  if (length(x) == 0) {
    return(NA_character_)
  }
  
  frequencies <- table(x)
  
  mode_values <- names(frequencies)[
    frequencies == max(frequencies)
  ]
  
  paste(mode_values, collapse = ", ")
}

## Función para calcular valores atípicos con la regla de Tukey (k x IQR)
detect_outliers_iqr <- function(x, k= 1.5) {
  
  #### Ignorar los valores faltantes
  x <- x[!is.na(x)]
  
  #### Cuartiles e IQR
  q1 <- quantile(x, 0.25, names = FALSE)
  q3 <- quantile(x, 0.75, names = FALSE)
  
  iqr <- q3 - q1
  
  #### Límites de la cerca (inferior y superior)
  lower_limit <- q1 - k * iqr
  upper_limit <- q3 + k * iqr
  
  #### Conteo de atípicos
  n_low  <- sum(x < lower_limit)
  n_high <- sum(x > upper_limit)
  n_out  <- n_low + n_high
  
  data.frame(
    n_valid         = length(x),
    q1              = q1,
    q3              = q3,
    iqr             = iqr,
    lower_limit     = lower_limit,
    upper_limit     = upper_limit,
    n_outliers_low  = n_low,
    n_outliers_high = n_high,
    n_outliers      = n_out,
    pct_outliers    = round(100 * n_out / length(x), 2)
  )
}
