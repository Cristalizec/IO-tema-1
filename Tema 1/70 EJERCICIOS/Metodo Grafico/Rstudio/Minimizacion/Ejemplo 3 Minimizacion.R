library(lpSolve)

# Definición del problema
obj <- c(25, 15)
const <- matrix(c(3,2,
                  1,1,
                  0,1), nrow=3, byrow=TRUE)
dir <- c(">=",">=",">=")
rhs <- c(18, 7, 5)

# Resolver minimización
resultado <- lp("min", obj, const, dir, rhs)

# Mostrar resultados
print(resultado$solution)
print(resultado$objval)

# Graficar base
plot(0,0, type="n", xlim=c(0,10), ylim=c(0,10),
     xlab="Pasteles (x)", ylab="Galletas (y)",
     main="Ejercicio 3: Minimización")

# Restricciones
abline(a=9, b=-1.5, col="blue", lwd=2)  # 3x+2y=18
abline(a=7, b=-1, col="red", lwd=2)     # x+y=7
abline(h=5, col="green", lwd=2)         # y=5

# Ejes
abline(v=0, col="black")
abline(h=0, col="black")

# Región factible (sombrada)
# Vértices relevantes: intersección de 3x+2y=18 y x+y=7
# Resolver:
# 3x + 2y = 18
# x + y = 7 -> y=7-x
# Sustituir: 3x + 2*(7-x)=18 -> 3x +14 -2x=18 -> x=4, y=3
v1 <- c(4,3)

# Otro vértice: intersección de x+y=7 con y=5 -> y=5, x=2
v2 <- c(2,5)

# Intersección de 3x+2y=18 con y=5 -> y=5, 3x+10=18 -> x=8/3 ≈2.67
v3 <- c(8/3,5)

# Formar polígono de región factible (aproximado)
polygon(x=c(v1[1], v2[1], v3[1],10,10),
        y=c(v1[2], v2[2], v3[2], v3[2],10),
        col=rgb(0.7,0.9,1,0.5), border=NA)

# Dibujar restricciones encima
abline(a=9, b=-1.5, col="blue", lwd=2)
abline(a=7, b=-1, col="red", lwd=2)
abline(h=5, col="green", lwd=2)

# Punto óptimo
points(resultado$solution[1], resultado$solution[2], col="purple", pch=19, cex=1.5)
text(resultado$solution[1], resultado$solution[2]+0.5, labels="Óptimo", col="purple")
