library(lpSolve)

# Definición del problema
obj <- c(50, 20)
const <- matrix(c(2,1,
                  1,1), nrow=2, byrow=TRUE)
dir <- c(">=", ">=")
rhs <- c(10,6)

# Resolver minimización
resultado <- lp("min", obj, const, dir, rhs)

# Mostrar resultados
print(resultado$solution)
print(resultado$objval)

# Graficar base
plot(0,0, type="n", xlim=c(0,10), ylim=c(0,10),
     xlab="Bolsos (x)", ylab="Mochilas (y)",
     main="Ejercicio 2: Minimización")

# Restricciones
abline(a=10, b=-2, col="blue", lwd=2)  # 2x+y=10
abline(a=6, b=-1, col="red", lwd=2)    # x+y=6

# Ejes
abline(v=0, col="black")
abline(h=0, col="black")

# Región factible (sombrada)
# Vértices relevantes:
# Intersección de 2x+y=10 y x+y=6
# Resolver:
# 2x + y = 10
# x + y = 6
# Restando: (2x+y)-(x+y)=10-6 → x=4, y=2
v1 <- c(4,2)

# Intersección con x>=0, y>=0 se puede usar (0,6) y (0,10)? Pero deben cumplir >=
# Para simplificar: sombrear polígono con vértices [punto óptimo, otros vértices]
polygon(x=c(v1[1],10,10,v1[1]), 
        y=c(v1[2], v1[2],10,10), 
        col=rgb(0.7,0.9,1,0.5), border=NA)

# Dibujar restricciones encima
abline(a=10, b=-2, col="blue", lwd=2)
abline(a=6, b=-1, col="red", lwd=2)

# Punto óptimo
points(resultado$solution[1], resultado$solution[2], col="purple", pch=19, cex=1.5)
text(resultado$solution[1], resultado$solution[2]+0.5, labels="Óptimo", col="purple")

