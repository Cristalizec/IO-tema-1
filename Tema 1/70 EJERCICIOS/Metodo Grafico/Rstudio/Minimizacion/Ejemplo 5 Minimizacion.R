library(lpSolve)

# Definición del problema
obj <- c(35, 50)
const <- matrix(c(1,2,
                  3,1), nrow=2, byrow=TRUE)
dir <- c(">=", ">=")
rhs <- c(14,18)

# Resolver minimización
resultado <- lp("min", obj, const, dir, rhs)

# Mostrar resultados
print(resultado$solution)
print(resultado$objval)

# Graficar base
plot(0,0, type="n", xlim=c(0,12), ylim=c(0,12),
     xlab="Camisas (x)", ylab="Pantalones (y)",
     main="Ejercicio 5: Minimización")

# Restricciones
# x + 2y = 14  -> y = 7 - 0.5x
abline(a=7, b=-0.5, col="blue", lwd=2)

# 3x + y = 18  -> y = 18 - 3x
abline(a=18, b=-3, col="red", lwd=2)

# Ejes
abline(v=0, col="black")
abline(h=0, col="black")

# Punto óptimo
points(resultado$solution[1], resultado$solution[2], col="purple", pch=19, cex=1.5)
text(resultado$solution[1], resultado$solution[2]+0.5, labels="Óptimo", col="purple")
