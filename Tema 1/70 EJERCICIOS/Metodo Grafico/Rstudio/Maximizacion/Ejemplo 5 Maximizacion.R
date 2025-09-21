# Instalar y cargar lpSolve si no lo tienes
# install.packages("lpSolve")
library(lpSolve)

# Definición del problema
obj <- c(60, 40)  
const <- matrix(c(2,1,
                  1,3), 
                nrow=2, byrow=TRUE)
dir <- c("<=", "<=")
rhs <- c(12, 15)

# Resolver
resultado <- lp("max", obj, const, dir, rhs)

# Mostrar resultados
print(resultado$solution)
print(resultado$objval)

# Graficar
plot(0, 0, type="n", xlim=c(0,10), ylim=c(0,10),
     xlab="Trigo (x)", ylab="Maíz (y)",
     main="Ejercicio 4: Agricultura")

# Restricciones en forma y = a + bx
# 2x + y = 12   -> y = 12 - 2x
abline(a=12, b=-2, col="blue", lwd=2)

# x + 3y = 15   -> y = 5 - (1/3)x
abline(a=5, b=-1/3, col="red", lwd=2)

# Ejes
abline(v=0, col="black")
abline(h=0, col="black")

# Punto óptimo
points(resultado$solution[1], resultado$solution[2], col="red", pch=19, cex=1.5)
text(resultado$solution[1], resultado$solution[2]+0.5, labels="Óptimo", col="red")