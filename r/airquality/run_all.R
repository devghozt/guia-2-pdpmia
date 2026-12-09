# ======================================================================
# run_all.R | Actividad 1 (airquality)
# ======================================================================
# Punto de entrada para ejecutar las fases disponibles en orden desde
# RStudio. Abrir primero el proyecto r/r.Rproj.
# Las fases 8 y 9 se ejecutarán automáticamente cuando sus scripts existan.
# ======================================================================

if (!requireNamespace("here", quietly = TRUE)) install.packages("here")

setup_file <- here::here("airquality", "00_setup.R")
functions_dir <- here::here("functions")

if (
  !file.exists(setup_file) ||
  !dir.exists(functions_dir)
) {
  stop(
    "No se encontró la estructura del proyecto R. ",
    "Abre r/r.Rproj en RStudio y vuelve a ejecutar airquality/run_all.R."
  )
}

phase_files <- c(
  "fase_01_conocer_datos.R",
  "fase_02_calidad_limpieza.R",
  "fase_03_resumen_numerico.R",
  "fase_04_univariado.R",
  "fase_05_atipicos.R",
  "fase_06_bivariado.R",
  "fase_07_multivariado.R",
  "fase_08_sensibilidad.R",
  "fase_09_conclusiones.R"
)

phase_paths <- file.path(here::here("airquality"), phase_files)
required_phases <- seq_len(7)
missing_required <- phase_files[
  required_phases[!file.exists(phase_paths[required_phases])]
]

if (length(missing_required) > 0) {
  stop(
    "Faltan scripts de fases requeridas: ",
    paste(missing_required, collapse = ", ")
  )
}

message("Inicializando el análisis de airquality...")
source(setup_file, local = .GlobalEnv)

for (phase_index in seq_along(phase_files)) {
  phase_file <- phase_files[phase_index]
  phase_path <- phase_paths[phase_index]

  if (!file.exists(phase_path)) {
    message(
      "Fase ", phase_index, " omitida: ",
      phase_file, " aún no existe."
    )
    next
  }

  message("Ejecutando fase ", phase_index, ": ", phase_file)
  source(phase_path, local = .GlobalEnv)
}

message("Flujo de fases de airquality finalizado.")
