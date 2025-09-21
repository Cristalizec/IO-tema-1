# Instalar y cargar lpSolve si no lo tienes
# install.packages("lpSolve")
library(lpSolve)

# Definición del problema
obj <- c(35, 50)  # Función objetivo
const <- matrix(c(1, 2,
                  3, 1), 
                nrow=2, byrow=TRUE)
dir <- c("<=", "<=")
rhs <- c(14, 18)

# Resolver con lpSolve
resultado <- lp("max", obj, const, dir, rhs)

# Mostrar resultados
print(resultado$solution)
print(resultado$objval)

# Graficar
plot(0, 0, type="n", xlim=c(0,10), ylim=c(0,10),
     xlab="Camisas (x)", ylab="Pantalones (y)",
     main="Ejercicio 5: Fábrica")

# Restricciones en forma y = a + bx
# x + 2y = 14  -> y = 7 - 0.5x
abline(a=7, b=-0.5, col="blue", lwd=2)

# 3x + y = 18  -> y = 18 - 3x
abline(a=18, b=-3, col="red", lwd=2)

# Ejes (no negatividad)
abline(v=0, col="black")
abline(h=0, col="black")

# Dibujar región factible
# Intersecciones con los ejes
p1 <- c(0, 7)          # (x=0, y=7)  restricción 1
p2 <- c(14, 0)         # (x=14, y=0) restricción 1
p3 <- c(0, 18)         # (x=0, y=18) restricción 2
p4 <- c(6, 0)          # (x=6, y=0)  restricción 2
p5 <- resultado$solution  # Punto óptimo

# Región factible como polígono
polygon(x=c(0, p1[1], p5[1], p4[1], 0),
        y=c(0, p1[2], p5[2], p4[2], 0),
        col=rgb(0.7,0.9,1,0.5), border=NA)

# Volver a dibujar las rectas encima del polígono
abline(a=7, b=-0.5, col="blue", lwd=2)
abline(a=18, b=-3, col="red", lwd=2)

# Marcar solución óptima
points(p5[1], p5[2], col="red", pch=19, cex=1.5)
text(p5[1], p5[2]+0.5, labels="Óptimo", col="red")