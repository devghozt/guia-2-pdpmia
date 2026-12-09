# ======================================================================
# palette.R
# ======================================================================
# Paleta de colores genérica compartida entre análisis.
# Los colores propios de cada conjunto de datos (meses, dietas, variables)
# se definen en el script 04_figuras_* correspondiente.
# ======================================================================

## Fase 0.4. Paleta de colores para los gráficos

### Histogramas y curvas de densidad
color_histogram_bars   <- "#00c3ff"   # barras del histograma
color_histogram_border <- "#000000"   # borde de las barras del histograma
color_density_curve    <- "#03071e"   # curva de densidad
color_mean_line        <- "#9d03ff"   # línea de la media
color_median_line      <- "#ff6b35"   # línea de la mediana

### Gráficos de barras por mes
color_bar_valid        <- "#00c3ff"   # registros válidos
color_bar_missing      <- "#ff6b35"   # valores faltantes (NA)
color_bar_border       <- "#03071e"   # borde y rótulos de las barras

### Diagramas de caja
color_boxplot_border <- "#03071e"   # borde de las cajas
color_reference_line <- "gray50"    # línea de referencia (z = 0)

### Gráficos de dispersión y PCA
color_point_border     <- "#03071e"   # borde de los puntos
color_variance_bars    <- "#00c3ff"   # barras de varianza explicada
color_cumulative_line  <- "#ff6b35"   # línea de varianza acumulada
