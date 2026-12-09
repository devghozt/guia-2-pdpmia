# ======================================================================
# fase_04_univariado.R  |  Actividad 1 (airquality)
# ======================================================================
# Fase 4. Análisis univariado: histogramas, barras y diagramas de caja.
# Exporta los gráficos a article/images/.../activity_1/phase_4/
# Requiere: fase_03_resumen_numerico.R (usa numeric_cols)
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

if (!exists("numeric_cols")) {
  source(here::here("r", "airquality", "fase_03_resumen_numerico.R"))
}

# Fase 4. Análisis Univariado

## Fase 4.a. Histograma de Ozone con curva de densidad


### Fase 4.a.1. Generar histograma
plot_ozone_distribution <- function() {
  
  #### Medidas estadísticas
  ozone_mean   <- mean(airquality_raw_df$Ozone, na.rm = TRUE)
  ozone_median <- median(airquality_raw_df$Ozone, na.rm = TRUE)
  
  #### Límite superior del eje Y
  h <- hist(airquality_raw_df$Ozone, plot = FALSE)
  ozone_density <- density(
    airquality_raw_df$Ozone,
    na.rm = TRUE,
    from = 0,
    to = max(h$breaks)
  )
  density_limit <- max(ozone_density$y, h$density) * 1.15
  
  #### Curva de densidad limitada al rango de los datos
  ozone_density <- density(
    airquality_raw_df$Ozone,
    na.rm = TRUE,
    from = 0,
    to = max(h$breaks)
  )
  
  #### Parámetros: márgenes normales
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)
  par(mar = c(5, 4, 4, 2), xpd = FALSE)
  
  #### Histograma
  hist(
    airquality_raw_df$Ozone,
    probability = TRUE,
    main = "Distribución de la concentración de Ozono",
    xlab = "Concentración de Ozono",
    ylab = "Densidad",
    col = color_histogram_bars,
    border = color_histogram_border,
    ylim = c(0, density_limit),
    xaxs = "i",
    yaxs = "i",
    xaxt = "n" 
  )
  
  axis(1, at = h$breaks)
  
  #### Densidad, media y mediana
  lines(ozone_density, col = color_density_curve, lwd = 2)
  abline(v = ozone_mean,   col = color_mean_line,lwd = 2, lty = 1)
  abline(v = ozone_median, col = color_median_line, lwd = 2, lty = 2)
  
  #### Leyenda dentro del plot
  legend(
    "topright",
    legend = c(
      "Curva de densidad",
      paste0("Media: ", round(ozone_mean, 2)),
      paste0("Mediana: ", round(ozone_median, 2))
    ),
    col = c(color_density_curve, color_mean_line, color_median_line),
    lwd = 2,
    lty = c(1, 1, 2),
    cex = 0.80,
    bty = "n"
  )
  
  box()
}
### Fase 4.a.3. Visualizar histograma
plot_ozone_distribution()

export_plot(plot_ozone_distribution, "phase_4", "ozone_distribution")

### Fase 4.a.4. Interpretación del histograma

# El histograma de Ozone presenta una distribución con asimetría
# positiva o hacia la derecha. La mayor concentración de
# observaciones se encuentra aproximadamente entre 0 y 50 unidades,
# mientras que la frecuencia disminuye para valores más elevados.

# La media es de 42.13 y la mediana de 31.50. Esta diferencia
# indica que existen observaciones con concentraciones elevadas
# que desplazan el promedio hacia la derecha.

# También se identifica una cola prolongada hacia los valores
# superiores, lo que sugiere la presencia de posibles valores
# extremos que requieren una revisión adicional.

# Para el análisis de la calidad del aire, esto significa que
# las concentraciones elevadas de ozono no representan el
# comportamiento de la mayoría de las observaciones, pero
# pueden influir significativamente en el promedio.
# Por esta razón, es conveniente considerar la mediana
# como medida complementaria de tendencia central.

## Fase 4.b. Histograma de Ozone por mes

### Fase 4.b.1. Seleccionar las observaciones de Ozone por mes
monthly_ozone <- split(
  airquality_raw_df$Ozone,
  airquality_raw_df$Month_abb,
  drop = TRUE
)

### Fase 4.b.2. Eliminar valores faltantes
monthly_ozone <- lapply(
  monthly_ozone,
  function(x) x[!is.na(x)]
)

### Fase 4.b.3. Definir intervalos comunes
ozone_range <- range(airquality_raw_df$Ozone, na.rm = TRUE)

common_breaks <- pretty(ozone_range, n = 10)

### Fase 4.b.4. Calcular histogramas y curvas de densidad
monthly_histograms <- lapply(
  monthly_ozone,
  function(x) {
    hist(
      x,
      breaks = common_breaks,
      freq = FALSE,
      plot = FALSE
    )
  }
)

monthly_densities <- lapply(
  monthly_ozone,
  function(x) {
    density(
      x,
      from = 0,
      to = max(ozone_range)
    )
  }
)

### Fase 4.b.5. Definir escala común del eje Y
common_ylim <- c(
  0,
  max(
    unlist(lapply(monthly_histograms, function(x) x$density)),
    unlist(lapply(monthly_densities, function(x) x$y))
  ) * 1.10
)

### Fase 4.b.6. Función para graficar el histograma de un mes
plot_ozone_month <- function(month) {
  
  month_data   <- monthly_ozone[[month]]
  month_mean   <- mean(month_data)
  month_median <- median(month_data)
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)
  par(mar = c(5, 4, 4, 2), xpd = FALSE)
  
  hist(
    month_data,
    breaks = common_breaks,
    freq = FALSE,
    main = paste("Distribución de Ozono -", month),
    xlab = "Concentración de Ozono",
    ylab = "Densidad",
    col = color_histogram_bars,
    border = color_histogram_border,
    xlim = range(common_breaks),
    ylim = common_ylim,
    xaxs = "i",
    yaxs = "i",
    xaxt = "n"
  )
  
  ### Eje X con los límites de cada intervalo
  axis(1, at = common_breaks)
  
  ### Curva de densidad, media y mediana
  lines(monthly_densities[[month]], col = color_density_curve, lwd = 2)
  abline(v = month_mean,   col = color_mean_line,lwd = 2, lty = 1)
  abline(v = month_median, col = color_median_line, lwd = 2, lty = 2)
  
  ### Leyenda con los valores del mes
  legend(
    "topright",
    legend = c(
      "Curva de densidad",
      paste0("Media: ", round(month_mean, 2)),
      paste0("Mediana: ", round(month_median, 2))
    ),
    col = c(color_density_curve, color_mean_line, color_median_line),
    lwd = 2,
    lty = c(1, 1, 2),
    cex = 0.80,
    bty = "n"
  )
  
  box()
}

### Fase 4.b.7. Exportar un histograma por mes
for (month in names(monthly_ozone)) {
  export_plot(
    plot_function = function() plot_ozone_month(month),
    phase = "phase_4",
    filename = paste0("ozone_distribution_", tolower(month))
  )
}

## Fase 4.c. Registros válidos y faltantes de Ozone por mes


### Fase 4.c.1. Conteo de válidos y faltantes por mes
month_order <- unique(as.character(airquality_raw_df$Month_abb))
month_fct   <- factor(airquality_raw_df$Month_abb, levels = month_order)

valid_counts <- as.numeric(tapply(!is.na(airquality_raw_df$Ozone), month_fct, sum))
na_counts    <- as.numeric(tapply(is.na(airquality_raw_df$Ozone), month_fct, sum))
total_counts <- as.numeric(table(month_fct))
na_percent   <- round(100 * na_counts / total_counts, 1)

ozone_quality_summary <- data.frame(
  Mes           = month_order,
  Total         = total_counts,
  Validos       = valid_counts,
  Faltantes     = na_counts,
  Pct_faltantes = na_percent
)
ozone_quality_summary

### Fase 4.c.3. Escala común del eje Y para ambos gráficos
common_ylim_bar <- c(0, max(valid_counts, na_counts) * 1.15)

### Fase 4.c.4. Función para graficar barras por mes
plot_monthly_bar <- function(values, main, ylab, bar_col, labels = values) {
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)
  par(mar = c(5, 4, 4, 2), xpd = FALSE)
  
  bar_centers <- barplot(
    height = values,
    names.arg = month_order,
    main = main,
    xlab = "Mes",
    ylab = ylab,
    col = bar_col,
    border = color_bar_border,
    ylim = common_ylim_bar,
    space = 0.4,        # separación entre barras (categorías)
    yaxs = "i",
    las = 1
  )
  
  ### Valor escrito sobre cada barra
  text(
    x = bar_centers,
    y = values,
    labels = labels,
    pos = 3,
    col = color_bar_border
  )
  
  box()
}

### Fase 4.c.5. Exportar gráfico de registros válidos
export_plot(
  plot_function = function() {
    plot_monthly_bar(
      values  = valid_counts,
      main    = "Registros válidos de Ozono por mes",
      ylab    = "Cantidad de registros válidos",
      bar_col = color_bar_valid
    )
  },
  phase = "phase_4",
  filename = "ozone_valid_by_month"
)

### Fase 4.c.6. Exportar gráfico de faltantes (con porcentaje)
export_plot(
  plot_function = function() {
    plot_monthly_bar(
      values  = na_counts,
      main    = "Valores faltantes (NA) de Ozono por mes",
      ylab    = "Cantidad de valores faltantes",
      bar_col = color_bar_missing,
      labels  = paste0(na_counts, " (", na_percent, "%)")
    )
  },
  phase = "phase_4",
  filename = "ozone_na_by_month"
)

### Fase 4.c.7. Interpretación de los registros válidos y faltantes

# Septiembre es el mes con más registros válidos de Ozone (29 de 30 días),
# mientras que junio es el mes con menos (9 de 30 días). Mayo, julio y
# agosto presentan la misma cantidad de registros válidos (26 de 31 días).

# El porcentaje de valores faltantes no es parejo entre meses. Mayo, julio
# y agosto pierden cada uno el 16.1% de sus registros y septiembre apenas
# el 3.3%, pero junio pierde el 70%. Junio concentra 21 de los 37 valores
# faltantes de Ozone, es decir, más de la mitad del total.

# Esta diferencia afecta la comparación del ozono entre meses. Las
# estadísticas de junio se calculan con solo 9 observaciones, por lo que
# su media, su mediana y la forma de su histograma son mucho menos
# estables que las de los demás meses, que se apoyan en 26 a 29 datos.
# Una sola observación extrema puede cambiar de forma notable el
# resultado de junio.

# Además, los histogramas por mes usan densidad, por lo que sus alturas
# son comparables pero no muestran cuántos datos hay detrás de cada uno.
# La forma de junio puede deberse al tamaño reducido de la muestra y no
# a un comportamiento real del ozono.

# Con estos gráficos no es posible saber por qué faltan tantos datos en
# junio. Si los faltantes se deben a una causa sistemática (por ejemplo,
# fallas del instrumento de medición en ciertos días) y no al azar, la
# media y la mediana de junio podrían estar sesgadas. Por eso, el aumento
# observado de ozono entre junio y julio debe interpretarse con cautela.

# Por último, al construir el dataset limpio con na.omit() (Fase 2.b),
# junio queda subrepresentado, ya que es el mes más afectado por los
# faltantes.

## Fase 4.d. Diagramas de caja

### Fase 4.d.1. Diagrama de caja global de Ozone (horizontal)

#### Fase 4.d.1.1. Cinco números de Tukey e IQR
# fivenum() devuelve: mínimo, Q1, mediana, Q3 y máximo (ignora los NA)
ozone_fivenum <- fivenum(airquality_raw_df$Ozone)
ozone_iqr <- IQR(airquality_raw_df$Ozone, na.rm = TRUE)

print(ozone_fivenum)
print(ozone_iqr)

#### Fase 4.d.1.2. Función para graficar
plot_ozone_boxplot_global <- function() {
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)
  par(mar = c(5, 4, 4, 2), xpd = FALSE)
  
  boxplot(
    airquality_raw_df$Ozone,
    horizontal = TRUE,                 # caja acostada
    main = "Diagrama de caja de la concentración de Ozono",
    xlab = "Concentración de Ozono",
    col = color_histogram_bars,
    border = color_boxplot_border,
    ylim = range(common_breaks)        # misma escala (0-180) que los histogramas
  )
  
  #### Los cinco números y el IQR escritos dentro del gráfico
  legend(
    "topright",
    title = "Resumen de cinco números",
    legend = c(
      paste0("Mínimo: ", ozone_fivenum[1]),
      paste0("Q1: ", ozone_fivenum[2]),
      paste0("Mediana: ", ozone_fivenum[3]),
      paste0("Q3: ", ozone_fivenum[4]),
      paste0("Máximo: ", ozone_fivenum[5]),
      paste0("IQR: ", round(ozone_iqr, 2))
    ),
    bty = "n",
    cex = 0.90
  )
}

### Fase 4.d.2. Diagrama de caja de Ozone por mes

plot_ozone_boxplot_monthly <- function() {
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)
  par(mar = c(6, 4, 4, 2), xpd = FALSE)
  
  #### Etiquetas con el mes y la cantidad de datos válidos
  month_labels <- paste0(
    names(monthly_ozone), " (n = ", lengths(monthly_ozone), ")"
  )
  
  boxplot(
    monthly_ozone,                     # lista en orden cronológico (May ... Sep)
    names = month_labels,
    main = "Concentración de Ozono por mes",
    xlab = "Mes",
    ylab = "Concentración de Ozono",
    col = color_month_boxes[names(monthly_ozone)],   # un color por mes
    border = color_boxplot_border,
    ylim = range(common_breaks),
    las = 1
  )
}

### Fase 4.d.3. Diagrama de caja de las variables estandarizadas

#### Fase 4.d.3.1. Estandarizar con scale()
# scale() resta la media y divide por la desviación estándar de cada columna
airquality_scaled_df <- as.data.frame(
  scale(airquality_raw_df[numeric_cols])
)

#### Verificación: las medias deben ser ~0 y las desviaciones ~1
round(colMeans(airquality_scaled_df, na.rm = TRUE), 4)
round(sapply(airquality_scaled_df, sd, na.rm = TRUE), 4)

#### Fase 4.d.3.2. Función para graficar
plot_boxplot_standardized <- function() {
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par), add = TRUE)
  par(mar = c(5, 4, 4, 2), xpd = FALSE)
  
  boxplot(
    airquality_scaled_df,
    main = "Variables numéricas estandarizadas",
    xlab = "Variable",
    ylab = "Valor estandarizado (puntaje z)",
    col = color_variable_boxes[names(airquality_scaled_df)],
    border = color_boxplot_border,
    las = 1
  )
  
  ### Línea de referencia en la media (z = 0)
  abline(h = 0, lty = 3, col = color_reference_line)
}

### Fase 4.d.4. Exportar los tres diagramas de caja
export_plot(plot_ozone_boxplot_global,    "phase_4", "ozone_boxplot_global")
export_plot(plot_ozone_boxplot_monthly,   "phase_4", "ozone_boxplot_monthly")
export_plot(plot_boxplot_standardized,    "phase_4", "variables_boxplot_standardized")

### Fase 4.d.5. Resumen exacto por mes (cinco números e IQR)
monthly_fivenum <- sapply(monthly_ozone, fivenum)
rownames(monthly_fivenum) <- c("min", "q1", "mediana", "q3", "max")
monthly_iqr <- sapply(monthly_ozone, IQR)

round(rbind(monthly_fivenum, IQR = monthly_iqr), 2)

### Fase 4.d.6. Interpretación de los diagramas de caja

# i. Ozone global
# El resumen de cinco números es: mínimo 1, Q1 18, mediana 31.5,
# Q3 63.5 y máximo 168, con un IQR de 45.25. La mediana está mucho
# más cerca de Q1 (13.5 unidades) que de Q3 (32 unidades), y el
# bigote superior es mucho más largo que el inferior. Esto confirma
# la asimetría positiva observada en el histograma y es coherente
# con una media (42.13) mayor que la mediana (31.5).
# El límite superior para considerar un valor atípico es
# 63.5 + 1.5 * 45.5 = 131.75, por lo que aparecen dos valores
# atípicos altos (uno cercano a 135 y el máximo de 168).
# Nota: el IQR de IQR() (45.25) difiere ligeramente de Q3 - Q1 con
# fivenum() (45.5), porque cada función calcula los cuartiles con un
# método distinto.

# ii. Ozone por mes
# Centro: julio y agosto tienen las medianas más altas (aprox. 60 y 52),
# mientras que mayo, junio y septiembre se mantienen entre 18 y 23.
# Dispersión: julio y agosto tienen las cajas más anchas (IQR
# aprox. 45 y 56) y bigotes que llegan a aprox. 135 y 168, mientras
# que mayo, junio y septiembre son mucho más compactos (IQR cercano a 20).
# Forma: en mayo, junio y septiembre la mediana queda cerca de Q1 y
# aparecen valores atípicos hacia arriba (cuatro en septiembre), es
# decir, asimetría positiva. En julio la caja es casi simétrica y en
# agosto la asimetría es leve, con un bigote superior largo.
# Por lo tanto, la asimetría del punto (a) sí persiste en la mayoría
# de los meses, pero es más débil en julio y agosto. Parte de la
# asimetría global se debe también a que se mezclan meses con ozono
# bajo (mayo, junio, septiembre) y meses con ozono alto (julio, agosto).
# Precaución: junio se apoya en solo 9 datos (n = 9), por lo que su
# caja es menos confiable que las de los demás meses.

# iii. Variables estandarizadas
# Al estar todas en la misma escala (puntaje z), la línea en 0
# representa la media de cada variable. Ozone tiene la mediana por
# debajo de 0 (aprox. -0.33) y los valores atípicos más lejanos
# (hasta aprox. 3.8 desviaciones estándar), lo que confirma su
# asimetría positiva y su mayor variabilidad relativa (Fase 3).
# Wind tiene la mediana casi en 0, pero presenta tres valores atípicos
# altos (hasta aprox. 3). Solar.R y Temp tienen la mediana por encima
# de 0 y un bigote inferior más largo, es decir, una leve asimetría
# negativa, y no presentan valores atípicos.
# La estandarización no cambia la forma de las distribuciones, solo
# permite comparar su posición, dispersión y valores extremos sin
# que influyan las unidades.
