velocidades <- c(
  0.8, 1.4, 1.9, 2.4, 3.2, 3.6, 4.5, 4.5, 4.6, 6.2,
  6.5, 7.7, 7.9, 9.9, 10.2, 10.3, 10.9, 11.1, 11.1, 11.6,
  11.8, 12.0, 13.1, 13.5, 13.7, 14.1, 14.2, 14.7, 15.0, 15.1,
  15.5, 15.8, 16.0, 17.5, 18.2, 20.2, 21.1, 21.5, 22.2, 22.4,
  23.1, 24.5, 25.7, 28.5, 34.6, 38.5, 43.0, 55.6, 71.3, 77.8
)

k <- 25
n <- length(velocidades)
L <- (k/100) * n

if (L == floor(L)) {
  valor_L <- velocidades[L]
  valor_L_plus_1 <- velocidades[L + 1]
  percentil_k <- (valor_L + valor_L_plus_1) / 2
} else {
  L_redondeado <- ceiling(L)
  percentil_k <- velocidades[L_redondeado]
}

print(paste("P", k, "=", percentil_k, "Mbps"))
print(paste("Aproximadamente", k, "% de las velocidades de datos son menores que", percentil_k, "Mbps"))
print(paste("Aproximadamente", 100-k, "% de las velocidades de datos son mayores que", percentil_k, "Mbps"))

percentil_R <- quantile(velocidades, k/100)
print(paste("Verificación con quantile() de R:", percentil_R))
#lo corri en la terminal source("C:/Users/veronicob/Desktop/r-exercise/Rmp1.R")

