# Analisis exploratorio de ChickWeight

data("ChickWeight")
pollitos <- data.frame(ChickWeight)
pollitos$Chick <- factor(as.character(pollitos$Chick), levels = 1:50)


# FASE 1. CONOCER LOS DATOS
head(pollitos)
tail(pollitos)
dim(pollitos)
str(pollitos)
summary(pollitos)
table(pollitos$Diet[pollitos$Time == 0])     # pollitos por dieta al inicio
# Cada fila es una medicion. weight: cuantitativa continua; Time: cuantitativa
# discreta; Chick y Diet: cualitativas nominales.

# Pregunta guia: a partir de que dia las dietas suplementadas se diferencian
# del control y si esa ventaja se mantiene hasta el dia 21.
# Justificacion: muestra cuando actua cada dieta, no solo el resultado final.

# FASE 2. CALIDAD Y LIMPIEZA
colSums(is.na(pollitos))
sum(duplicated(pollitos))
# No hay datos faltantes ni duplicados.

conteo <- table(pollitos$Chick)
incompletos <- names(conteo)[conteo < 12]
excluidos <- pollitos[pollitos$Chick %in% incompletos, ]

pl <- droplevels(pollitos[!(pollitos$Chick %in% incompletos), ])
d21 <- droplevels(pollitos[pollitos$Time == 21, ])
setequal(d21$Chick, pl$Chick)                # TRUE: son los mismos pollitos

(nrow(pollitos) - nrow(pl)) / nrow(pollitos) * 100   # % de filas excluidas
length(incompletos) / 50 * 100                       # % de pollitos excluidos
table(excluidos$Diet[excluidos$Time == 0])
# Se excluye 6.57% de las filas y 10% de los pollitos: 4 de la dieta 1 y 1 de
# la dieta 4. No parece aleatorio.


# FASE 3. RESUMEN NUMERICO
cv <- function(x) sd(x) / mean(x) * 100
resumen <- function(x) {
  round(c(n = length(x), media = mean(x), mediana = median(x), sd = sd(x),
          CV = cv(x), min = min(x), Q1 = quantile(x, 0.25, names = FALSE),
          Q3 = quantile(x, 0.75, names = FALSE), max = max(x), IQR = IQR(x)), 2)
}

resumen(pl$weight)
# Media 124.95 g y mediana 106.5 g; CV de 57.57%: los pesos son muy variables.

unique(pl$Time)
# Time es el calendario del experimento, no una medicion: su media y su CV no
# tienen interpretacion.

tabla21 <- sapply(split(d21$weight, d21$Diet), resumen)
tabla21[c("n", "media", "mediana", "sd", "CV"), ]

medias21 <- tapply(d21$weight, d21$Diet, mean)
medias21[2:4] - medias21[1]                      # diferencia en gramos
(medias21[2:4] - medias21[1]) / medias21[1] * 100   # diferencia en %
# La dieta 3 es la mayor (+92.55 g, 52.07% sobre el control), luego la 4
# (+34.21%) y la 2 (+20.79%). La dieta 4 es la mas homogenea (CV 18.17%).


# FASE 4. ANALISIS UNIVARIADO
hist(pl$weight, freq = FALSE, ylim = c(0, 0.008), main = "Peso (pollitos completos)",
     xlab = "Peso (g)", ylab = "Densidad")
lines(density(pl$weight))
abline(v = mean(pl$weight), col = "red", lwd = 2)
abline(v = median(pl$weight), col = "blue", lwd = 2)
legend("topright", c("Media", "Mediana"), col = c("red", "blue"), lwd = 2)
# Asimetria positiva (media > mediana): se mezclan edades; hay muchos pesos
# bajos y pocos muy altos.

par(mfrow = c(2, 2))
for (d in 1:4) {
  hist(d21$weight[d21$Diet == d], breaks = seq(50, 400, 50), ylim = c(0, 8),
       main = paste("Dieta", d), xlab = "Peso al dia 21 (g)", ylab = "Pollitos")
}
par(mfrow = c(1, 1))
# La dieta 3 se desplaza hacia pesos mas altos; la dieta 1, hacia pesos bajos.

inicio <- table(pollitos$Diet[pollitos$Time == 0])
final <- table(d21$Diet)
barplot(rbind(inicio, final), beside = TRUE, ylim = c(0, 25),
        legend.text = c("Al inicio", "Completaron"),
        main = "Pollitos por dieta", xlab = "Dieta", ylab = "Cantidad")
# La mayor perdida ocurre en la dieta 1 (de 20 a 16).

qqnorm(d21$weight, main = "Q-Q del peso al dia 21")
qqline(d21$weight)
# Los puntos siguen aproximadamente la recta. Con 9 a 16 pollitos por dieta,
# esto no garantiza normalidad.

tapply(pl$weight, pl$Time, cv)[c("0", "10", "21")]
boxplot(weight ~ Time, data = pl, main = "Peso por dia",
        xlab = "Dia", ylab = "Peso (g)")
# El CV pasa de 2.77% a 20.43% y 32.7%. La dispersion crece porque cada
# pollito crece a un ritmo distinto.


# FASE 5. VALORES ATIPICOS
atipicos <- function(x) {
  q1 <- quantile(x, 0.25)
  q3 <- quantile(x, 0.75)
  x[x < q1 - 1.5 * IQR(x) | x > q3 + 1.5 * IQR(x)]
}
atipicos(d21$weight)
tapply(d21$weight, d21$Diet, atipicos)
boxplot(weight ~ Diet, data = d21, main = "Peso al dia 21 por dieta",
        xlab = "Dieta", ylab = "Peso (g)")
# No hay atipicos, ni global ni por dieta. Los extremos son variacion biologica.
# Con pocos datos los cuartiles son inestables y la regla detecta poco.


# FASE 6. ANALISIS BIVARIADO
r <- cor(pl$Time, pl$weight)
plot(pl$Time, pl$weight, col = pl$Diet, pch = 19,
     main = paste("Peso vs dia, r =", round(r, 3)), xlab = "Dia", ylab = "Peso (g)")
abline(lm(weight ~ Time, data = pl), lwd = 2)
legend("topleft", paste("Dieta", 1:4), col = 1:4, pch = 19)
# Relacion positiva y fuerte (r = 0.839). Es solo descriptiva: cada pollito se
# repite 12 veces y la variacion crece con la edad.

por_pollito <- data.frame(Diet = pl$Diet[pl$Time == 0],
                          d0 = pl$weight[pl$Time == 0],
                          d10 = pl$weight[pl$Time == 10],
                          d21 = pl$weight[pl$Time == 21])
por_pollito$ganancia <- por_pollito$d21 - por_pollito$d0

pairs(por_pollito[, -1], col = por_pollito$Diet, pch = 19)

m <- cor(por_pollito[, -1])
round(m, 3)
image(1:4, 1:4, m, axes = FALSE, xlab = "", ylab = "", zlim = c(-1, 1),
      col = hcl.colors(20, "Blue-Red"), main = "Correlaciones")
axis(1, 1:4, colnames(m))
axis(2, 1:4, colnames(m))
text(row(m), col(m), round(m, 2))
# El peso al dia 10 se asocia con el final (r = 0.69). La ganancia da r = 1
# porque se calcula con el peso final y el inicial casi no varia. El peso
# inicial no anticipa el final (r = -0.30).


# FASE 7. ANALISIS MULTIVARIADO
medias <- tapply(pl$weight, list(pl$Time, pl$Diet), mean)
round(medias, 2)
dias <- as.numeric(rownames(medias))
matplot(dias, medias, type = "b", pch = 19, lty = 1, col = 1:4,
        main = "Crecimiento promedio por dieta", xlab = "Dia", ylab = "Peso (g)")
legend("topleft", paste("Dieta", 1:4), col = 1:4, pch = 19)

round((medias[, 2:4] - medias[, 1]) / medias[, 1] * 100, 1)
# Al dia 0 los pesos son similares (diferencia maxima 2.1%). Criterio: primer
# dia en que la diferencia con la dieta 1 supera 5% y se mantiene. Dietas 3 y 4:
# dia 2; dieta 2: dia 4.

tabla_pca <- data.frame(d0 = pl$weight[pl$Time == 0],
                        d8 = pl$weight[pl$Time == 8],
                        d14 = pl$weight[pl$Time == 14],
                        d21 = pl$weight[pl$Time == 21])
pca <- prcomp(tabla_pca, scale. = TRUE)
summary(pca)
pca$rotation
dieta <- pl$Diet[pl$Time == 0]
plot(pca$x[, 1], pca$x[, 2], col = dieta, pch = 19,
     main = "PCA por dieta", xlab = "PC1", ylab = "PC2")
legend("topright", paste("Dieta", 1:4), col = 1:4, pch = 19)
# PC1 (67%) representa el crecimiento (dias 8, 14 y 21) y PC2 (22.5%) el peso
# inicial. Las dietas se solapan: no hay grupos bien diferenciados.


# FASE 8. SENSIBILIDAD
comparar <- function(todos, completos) {
  a <- tapply(todos$weight, todos$Diet, mean)
  b <- tapply(completos$weight, completos$Diet, mean)
  round(cbind(todos = a, completos = b, dif_pct = (b - a) / a * 100), 2)
}
comparar(pollitos, pl)
comparar(pollitos[pollitos$Time == 10, ], pl[pl$Time == 10, ])
comparar(pollitos[pollitos$Time == 20, ], pl[pl$Time == 20, ])
# El dia 21 no informa: los pollitos que abandonaron no tienen medicion ese dia.

ultimo <- excluidos[!duplicated(excluidos$Chick, fromLast = TRUE), ]
prom <- aggregate(weight ~ Time + Diet, data = pl, FUN = mean)
comp <- merge(ultimo, prom, by = c("Time", "Diet"), suffixes = c("", "_dieta"))
comp$dif_pct <- round((comp$weight - comp$weight_dieta) / comp$weight_dieta * 100, 1)
comp
# Los 5 excluidos pesaban menos que su dieta: la desercion no parece aleatoria.
# La dieta 3 sigue siendo la mejor. Al excluirlos, las dietas 1 (+4.87%) y 4
# (+2.27%) quedan sobreestimadas.


# FASE 9. CONCLUSIONES
tapply(por_pollito$ganancia, por_pollito$Diet, mean) / 21   # g por dia
# 1. El peso promedio paso de 41.1 g a 218.7 g en 21 dias.
# 2. La dieta 3 logra el mayor peso (270.3 g) y tasa (10.93 g/dia); la 1, el
#    menor (177.8 g y 6.49 g/dia).
# 3. El CV crecio de 2.8% a 32.7% y no hubo atipicos al dia 21.
# 4. Los incompletos (10% de los pollitos) eran livianos y su exclusion eleva
#    el promedio de las dietas 1 y 4.
# 5. El crecimiento se acelero: de 6.9 g/dia (dias 0 a 10) a 9.9 g/dia (10 a 21).
# 6. La edad y el peso tienen una relacion positiva y fuerte (r = 0.84).
# 7. Al dia 21, la dieta 4 fue la mas homogenea (CV 18.2%) y la 2 la mas
#    dispersa (CV 36.4%).
# 8. La dieta 4 lidero al comienzo, pero la 3 la supero desde el dia 14.
# 9. El peso al dia 10 anticipa mejor el peso final (r = 0.69) que el inicial
#    (r = -0.30).
# 10. Las dietas 3 y 4 se diferencian del control desde el dia 2 y la 2 desde
#     el dia 4; la ventaja se mantiene hasta el dia 21.