//Definir Funciones
Funcion distanciaLocal <- TomarDistancia
    Definir distanciaAux Como Real
    Escribir "Ingrese la distancia a recorrer (en Km):"
    Leer distanciaAux
    distanciaLocal <- distanciaAux
FinFuncion

Funcion velocidadLocal <- TomarVelocidad
    Definir velocidadAux Como Real
    Escribir "Ingrese la velocidad del vehículo (en Km/h):"
    Leer velocidadAux
    velocidadLocal <- velocidadAux
FinFuncion

SubProceso MostrarTiempo(tiempoCalculado)
    Definir tiempoAux Como Real
    tiempoAux <- redon(tiempoCalculado * 100) / 100
    Escribir "El tiempo estimado es ", tiempoAux, " horas"
FinSubProceso

SubProceso MostrarErrorVelocidad
    Escribir "La velocidad debe ser mayor a cero"
FinSubProceso

// Algoritmo principal
Algoritmo Simulacion_de_Viajes_XD
    Definir distancia, velocidad, tiempo Como Real
    Definir respuesta Como Caracter
    
    respuesta <- "si"
	
    Mientras respuesta = "si" Hacer
        distancia <- TomarDistancia()
        velocidad <- TomarVelocidad()
		
        Si velocidad > 0 Entonces
            tiempo <- distancia / velocidad
            MostrarTiempo(tiempo)
        SiNo
            MostrarErrorVelocidad()
        FinSi
		
        Escribir "¿Desea simular otro viaje? (si/no)"
        Leer respuesta
    FinMientras
	
    Escribir "Fin de la simulación"
FinAlgoritmo
