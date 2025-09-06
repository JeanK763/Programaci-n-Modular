// definir funciones
Funcion distanciaCarro <- solicitarDistanciaCarro(numeroCarro)
    Definir distanciaAux Como Real
    Escribir "Ingrese la distancia recorrida por el carro ", numeroCarro, " (km):"
    Leer distanciaAux
    distanciaCarro <- distanciaAux    // Retornar distancia ingresada
FinFuncion

Funcion tiempoCarro <- solicitarTiempoCarro(numeroCarro)
    Definir tiempoAux Como Real
    Escribir "Ingrese el tiempo que tomó el carro ", numeroCarro, " (horas):"
    Leer tiempoAux
    tiempoCarro <- tiempoAux          // Retornar tiempo ingresado
FinFuncion

Funcion velocidad <- calcularVelocidad(distancia, tiempo)
    Definir velocidadAux Como Real
    velocidadAux <- distancia / tiempo
    velocidad <- velocidadAux        // Retornar velocidad calculada
FinFuncion

Funcion promedioVelocidad <- calcularPromedioVelocidades(velocidad1, velocidad2)
    Definir promedioAux Como Real
    promedioAux <- (velocidad1 + velocidad2) / 2
    promedioVelocidad <- promedioAux    // Retornar promedio calculado
FinFuncion

// Algoritmo principal 
Algoritmo VelocidadCarros
    Definir distancia1, tiempo1, velocidad1 Como Real
    Definir distancia2, tiempo2, velocidad2 Como Real
    Definir velocidadPromedio Como Real
	
    distancia1 <- solicitarDistanciaCarro(1)
    tiempo1 <- solicitarTiempoCarro(1)
    velocidad1 <- calcularVelocidad(distancia1, tiempo1)
	
    distancia2 <- solicitarDistanciaCarro(2)
    tiempo2 <- solicitarTiempoCarro(2)
    velocidad2 <- calcularVelocidad(distancia2, tiempo2)
	
    velocidadPromedio <- calcularPromedioVelocidades(velocidad1, velocidad2)
	
    Escribir "La velocidad del primer carro es: ", velocidad1, " km/h"
    Escribir "La velocidad del segundo carro es: ", velocidad2, " km/h"
    Escribir "El promedio de velocidad entre los dos carros es: ", velocidadPromedio, " km/h"
FinAlgoritmo
