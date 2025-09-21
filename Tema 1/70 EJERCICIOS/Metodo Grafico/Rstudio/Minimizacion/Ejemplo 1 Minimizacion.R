library(lpSolve)

# Definición del problema
obj <- c(40, 30)
const <- matrix(c(1,1,
                  1,0,
                  0,1), 
                nrow=3, byrow=TRUE)
dir <- c(">=", ">=", ">=")
rhs <- c(8, 6, 5)

# Resolver minimización
resultado <- lp("min", obj, const, dir, rhs)

# Mostrar resultados
print(resultado$solution)
print(resultado$objval)

# Graficar base
plot(0,0, type="n", xlim=c(0,12), ylim=c(0,12),
     xlab="Mesas (x)", ylab="Sillas (y)",
     main="Ejercicio 1: Minimización")

# Restricciones
# x + y = 8
abline(a=8, b=-1, col="blue", lwd=2)

# x = 6
abline(v=6, col="red", lwd=2)

# y = 5
abline(h=5, col="green", lwd=2)

# Región factible (ejemplo con polígono)
# Vértices relevantes:
# (6,5), (6,8-6=2) no válido porque y>=5, entonces tomamos (6,5)
# Intersección x=6 con x+y=8 -> (6,2) pero no cumple y>=5, descartado
# Intersección y=5 con x+y=8 -> (3,5)
# Y la intersección de x=6, y=5 queda (6,5)
# Punto óptimo lo da lpSolve -> resultado$solution

polygon(x=c(6, resultado$solution[1], 3), 
        y=c(5, resultado$solution[2], 5), 
        col=rgb(0.7,0.9,1,0.5), border=NA)

# Dibujar restricciones otra vez para remarcar
abline(a=8, b=-1, col="blue", lwd=2)
abline(v=6, col="red", lwd=2)
abline(h=5, col="green", lwd=2)

# Marcar solución óptima
points(resultado$solution[1], resultado$solution[2], col="purple", pch=19, cex=1.5)
text(resultado$solution[1], resultado$solution[2]+0.5, labels="Óptimo", col="purple")

