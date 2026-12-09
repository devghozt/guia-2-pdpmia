# ======================================================================
# fase_06_bivariado.R  |  Actividad 1 (airquality)
# ======================================================================
# Fase 6. Análisis bivariado: dispersión, correlación, lm y mapa de calor.
# Exporta los gráficos a article/images/.../activity_1/phase_6/
# Requiere: fase_03_resumen_numerico.R (usa numeric_cols)
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

if (!exists("numeric_cols")) {
  source(here::here("r", "airquality", "fase_03_resumen_numerico.R"))
}

# Fase 6. Análisis bivariado

## Fase 6.a. Relación entre Temp y Ozone

### Fase 6.a.1. Preparar los datos para el análisis
# Se conservan únicamente las observaciones que tienen
# valores disponibles en Temp y Ozone.
airquality_bivariate_df <- airquality_raw_df[
  complete.cases(
    airquality_raw_df[, c("Temp", "Ozone")]
  ),
]

### Fase 6.a.2. Calcular el coeficiente de correlación
temperature_ozone_correlation <- cor(
  airquality_bivariate_df$Temp,
  airquality_bivariate_df$Ozone,
  method = "pearson"
)

print(temperature_ozone_correlation)

### Fase 6.a.3. Calcular la recta de tendencia general
temperature_ozone_model <- lm(
  Ozone ~ Temp,
  data = airquality_bivariate_df
)

print(summary(temperature_ozone_model))

### Fase 6.a.4. Función para generar el diagrama de dispersión
plot_temperature_ozone <- function() {
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)
  
  par(
    mar = c(5, 4.5, 4, 2),
    cex.main = 1.2,
    cex.lab = 1.05,
    cex.axis = 0.9
  )
  
  ### Crear el diagrama de dispersión
  plot(
    airquality_bivariate_df$Temp,
    airquality_bivariate_df$Ozone,
    main = "Relación entre Temperatura y Ozono",
    xlab = "Temperatura (°F)",
    ylab = "Concentración de Ozono",
    pch = 19,
    cex = 1.05,
    col = adjustcolor(
      color_month_boxes[as.character(airquality_bivariate_df$Month_abb)],
      alpha.f = 0.8
    ),
    xlim = range(airquality_bivariate_df$Temp),
    ylim = range(airquality_bivariate_df$Ozone),
    xaxs = "r",
    yaxs = "r"
  )
  
  ### Agregar recta de tendencia general
  abline(
    temperature_ozone_model,
    col = color_density_curve,
    lwd = 2.5
  )
  
  ### Agregar leyenda
  legend(
    "topleft",
    legend = names(color_month_boxes),
    col = color_month_boxes,
    pch = 19,
    title = "Mes",
    bty = "n",
    cex = 0.9,
    pt.cex = 1.1
  )
  
  ### Agregar coeficiente de correlación
  legend(
    "bottomright",
    legend = paste0(
      "Correlación (r): ",
      round(temperature_ozone_correlation, 3)
    ),
    bty = "o",
    bg = "white",
    cex = 0.9
  )
  
  box(col = color_boxplot_border, lwd = 1.2)
}

### Fase 6.a.5. Visualizar y exportar el gráfico
plot_temperature_ozone()

export_plot(
  plot_function = plot_temperature_ozone,
  phase = "phase_6",
  filename = "temperature_ozone_scatter"
)


## Fase 6.b. Matriz de dispersión y correlaciones

### Fase 6.b.1. Seleccionar las variables numéricas
correlation_df <- airquality_raw_df[numeric_cols]

### Fase 6.b.2. Calcular la matriz de correlaciones
# Se utiliza eliminación por pares para aprovechar los
# registros disponibles en cada combinación de variables.
correlation_matrix <- cor(
  correlation_df,
  use = "pairwise.complete.obs",
  method = "pearson"
)

print(round(correlation_matrix, 3))


### Fase 6.b.3. Función para generar la matriz de dispersión
plot_scatter_matrix <- function() {
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)
  
  ### Colores según el mes de cada observación
  month_values <- as.character(airquality_raw_df$Month_abb)
  
  month_point_colors <- unname(
    color_month_boxes[month_values]
  )
  
  ### Meses presentes en los datos
  observed_months <- names(color_month_boxes)[
    names(color_month_boxes) %in% unique(month_values)
  ]
  
  ### Márgenes y espacio para la leyenda
  par(
    mar = c(3.5, 3.5, 3, 1),
    oma = c(5, 1, 3, 1)
  )
  
  ### Función para dibujar puntos y tendencia
  panel_scatter_trend <- function(x, y, ...) {
    
    points(
      x,
      y,
      ...
    )
    
    valid_data <- complete.cases(x, y)
    
    if (sum(valid_data) > 1) {
      
      abline(
        lm(y[valid_data] ~ x[valid_data]),
        col = color_density_curve,
        lwd = 1.5
      )
    }
  }
  
  ### Matriz de dispersión
  pairs(
    correlation_df,
    main = "Matriz de dispersión de variables meteorológicas",
    lower.panel = panel_scatter_trend,
    upper.panel = panel_scatter_trend,
    pch = 19,
    col = adjustcolor(month_point_colors, alpha.f = 0.75),
    cex = 0.8,
    gap = 1.1
  )
  
  ### Leyenda de los meses en el margen inferior
  par(xpd = NA)
  
  legend(
    x = grconvertX(0.5, from = "ndc", to = "user"),
    y = grconvertY(0.035, from = "ndc", to = "user"),
    xjust = 0.5,
    yjust = 0.5,
    legend = observed_months,
    col = color_month_boxes[observed_months],
    pch = 19,
    title = "Mes",
    horiz = TRUE,
    bty = "n",
    cex = 0.95
  )
}


### Fase 6.b.4. Visualizar y exportar la matriz de dispersión
plot_scatter_matrix()

export_plot(
  plot_function = plot_scatter_matrix,
  phase = "phase_6",
  filename = "scatter_matrix",
  width = 12,
  height = 12
)

### Fase 6.b.5. Función para generar el mapa de calor
plot_correlation_heatmap <- function() {
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)
  
  par(
    mar = c(6, 6, 4, 2),
    cex.main = 1.2,
    cex.lab = 1.05,
    cex.axis = 0.95
  )
  
  ### Crear el mapa de calor
  image(
    x = seq_len(ncol(correlation_matrix)),
    y = seq_len(nrow(correlation_matrix)),
    z = t(correlation_matrix[nrow(correlation_matrix):1, ]),
    col = colorRampPalette(
      c("#ff6b35", "#f8f9fa", "#00c3ff")
    )(100),
    zlim = c(-1, 1),
    axes = FALSE,
    xlab = "",
    ylab = "",
    main = "Mapa de calor de correlaciones"
  )
  
  ### Etiquetas de los ejes
  axis(
    1,
    at = seq_len(ncol(correlation_matrix)),
    labels = colnames(correlation_matrix),
    las = 2
  )
  
  axis(
    2,
    at = seq_len(nrow(correlation_matrix)),
    labels = rev(rownames(correlation_matrix)),
    las = 1
  )
  
  ### Escribir el coeficiente r en cada celda
  for (i in seq_len(nrow(correlation_matrix))) {
    for (j in seq_len(ncol(correlation_matrix))) {
      
      correlation_value <- correlation_matrix[
        nrow(correlation_matrix) - i + 1,
        j
      ]
      
      text(
        x = j,
        y = i,
        labels = round(correlation_value, 2),
        col = ifelse(abs(correlation_value) >= 0.55, "white", "#03071e"),
        cex = 1.15,
        font = 2
      )
    }
  }
  
  ### Marco del mapa de calor
  box(col = color_boxplot_border, lwd = 1.2)
}

### Fase 6.b.6. Visualizar y exportar el mapa de calor
plot_correlation_heatmap()

export_plot(
  plot_function = plot_correlation_heatmap,
  phase = "phase_6",
  filename = "correlation_heatmap"
)


### Fase 6.b.7. Identificar las asociaciones lineales más fuertes

# Se obtiene el triángulo superior de la matriz para evitar
# comparar dos veces las mismas parejas de variables.
correlation_pairs <- which(
  upper.tri(correlation_matrix),
  arr.ind = TRUE
)

correlation_summary <- data.frame(
  variable_1 = rownames(correlation_matrix)[correlation_pairs[, 1]],
  variable_2 = colnames(correlation_matrix)[correlation_pairs[, 2]],
  correlation = correlation_matrix[correlation_pairs]
)

### Ordenar las asociaciones por magnitud absoluta
correlation_summary <- correlation_summary[
  order(abs(correlation_summary$correlation), decreasing = TRUE),
]

print(correlation_summary)


### Fase 6.b.8. Identificar las asociaciones positivas y negativas
strongest_positive_correlation <- correlation_summary[
  which.max(correlation_summary$correlation),
]

strongest_negative_correlation <- correlation_summary[
  which.min(correlation_summary$correlation),
]

print(strongest_positive_correlation)
print(strongest_negative_correlation)


### Fase 6.b.9. Interpretación de los resultados

# El diagrama de dispersión permite analizar la relación entre
# la temperatura y la concentración de ozono. La recta de
# tendencia representa el comportamiento lineal general,
# mientras que el coeficiente de Pearson mide la dirección
# y la intensidad de dicha asociación.

# Una correlación positiva indica que ambas variables tienden
# a aumentar conjuntamente. Una correlación negativa indica
# que una variable tiende a disminuir cuando la otra aumenta.
# Cuanto más cercano esté el valor absoluto de r a 1,
# más fuerte será la asociación lineal.

# La matriz de dispersión permite observar la forma de las
# relaciones entre las variables. Si los puntos siguen una
# trayectoria aproximadamente recta, existe un comportamiento
# lineal. Si presentan una trayectoria curva, una correlación
# lineal puede no representar adecuadamente la relación.

# El mapa de calor facilita la comparación de las correlaciones
# positivas y negativas entre Ozone, Solar.R, Wind y Temp.
# Las asociaciones más fuertes se identifican mediante los
# valores de r más cercanos a 1 o -1.

# Se utiliza eliminación por pares para las correlaciones,
# porque cada pareja de variables puede aprovechar todas las
# observaciones disponibles sin descartar registros completos
# por valores faltantes en otras columnas.

# Las correlaciones representan asociaciones estadísticas,
# no relaciones causales. Las condiciones meteorológicas
# pueden estar relacionadas entre sí y con la concentración
# de ozono, pero estos resultados no demuestran causalidad.