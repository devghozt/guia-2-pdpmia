# ======================================================================
# export_plot.R
# ======================================================================
# Funciones reutilizables para exportar gráficos como PNG.
# Usadas por los scripts 04_figuras_* de airquality y chickweight.
# ======================================================================

## Función para crear directorios si no existen, por fase
create_dir <- function(base_dir, phase) {
  phase_dir <- file.path(base_dir, phase)
  dir.create(phase_dir, recursive = TRUE, showWarnings = FALSE)
  return(phase_dir)
}

## Función reutilizable para exportar gráficos
# base_dir: carpeta de la actividad donde se guardan las imágenes. Por
# defecto toma la variable `activity_dir`, que define cada script 04_figuras_*.
export_plot <- function(plot_function, phase, filename,
                        width = 12, height = 8, base_dir = activity_dir) {

  phase_dir <- create_dir(base_dir, phase)
  file_path <- file.path(phase_dir, paste0(filename, ".png"))

  ### Exportar imagen PNG con dimensiones y resolución estandarizadas
  png(
    filename = file_path,
    width = width,
    height = height,
    units = "in",
    res = 300,
    pointsize = 12,
    bg = "white"
  )

  on.exit(dev.off(), add = TRUE)

  plot_function()

  message("Imagen guardada en: ", normalizePath(file_path))
}
