required_packages <- c("here")

installed_packages <- vapply(
  required_packages,
  requireNamespace,
  logical(1),
  quietly = TRUE
)
missing_packages <- required_packages[!installed_packages]

if (length(missing_packages) > 0L) {
  install.packages(
    missing_packages,
    repos = "https://cloud.r-project.org"
  )
}

still_missing <- required_packages[
  !vapply(
    required_packages,
    requireNamespace,
    logical(1),
    quietly = TRUE
  )
]

if (length(still_missing) > 0L) {
  stop(
    "No se pudieron instalar estas dependencias de R: ",
    paste(still_missing, collapse = ", ")
  )
}

message("Dependencias de R disponibles: ", paste(required_packages, collapse = ", "))
