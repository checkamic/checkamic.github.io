# Casos de prueba de la calculadora CHECKAMIC ATTR-CM
# Reproduce las probabilidades a partir de modelo.json (parámetros publicados) y,
# con --comprobar, las compara con verificacion/casos_prueba.csv (tolerancia 0.05 puntos %).
# Uso (desde la raíz del repositorio):
#   Rscript verificacion/casos_prueba.R              # muestra la tabla
#   Rscript verificacion/casos_prueba.R --comprobar  # verifica frente al CSV
suppressPackageStartupMessages(library(jsonlite))
args <- commandArgs(trailingOnly = TRUE)
m  <- fromJSON("modelo.json")
cf <- m$coefficients
cat("SHA-256 de modelo.json:", digest_sha <- tryCatch(
      { suppressPackageStartupMessages(library(digest)); digest::digest(file = "modelo.json", algo = "sha256") },
      error = function(e) "(instale el paquete 'digest' para calcularla)"), "\n")
casos <- read.csv("verificacion/casos_prueba.csv")
lp <- with(casos, m$intercept + cf$age_years * age_years + cf$ivsd_mm * ivsd_mm +
             cf$normotension * normotension + cf$bilateral_cts * bilateral_cts +
             cf$low_qrs_voltage * low_qrs_voltage)
casos$lp_R   <- round(lp, 4)
casos$prob_R <- round(100 * plogis(lp), 1)
print(casos[, c("caso","age_years","ivsd_mm","normotension","bilateral_cts","low_qrs_voltage","prob_pct","prob_R")], row.names = FALSE)
if ("--comprobar" %in% args) {
  dif <- abs(casos$prob_R - casos$prob_pct)
  if (all(dif <= 0.05)) { cat("\nOK: los", nrow(casos), "casos coinciden con la calculadora.\n") } else {
    cat("\nERROR en los casos:", casos$caso[dif > 0.05], "\n"); quit(status = 1) }
}
