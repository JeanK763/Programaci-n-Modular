//Definir Funciones
Funcion tempLocal <- LeerTemperatura
    Definir tempAux Como Real
    Escribir "Ingrese la temperatura actual (°C): "
    Leer tempAux
    tempLocal <- tempAux
FinFuncion

Funcion enRango <- TemperaturaEnRango(temperatura)
    Si temperatura >= 18 Y temperatura <= 25 Entonces
        enRango <- Verdadero
    SiNo
        enRango <- Falso
    FinSi
FinFuncion

SubProceso MostrarAlerta
    Escribir "Alerta: La temperatura está fuera del rango (18°C - 25°C)."
FinSubProceso

SubProceso MostrarTemperaturaAceptable(temperatura)
    Escribir "Temperatura aceptable: ", temperatura, "°C. Sensor estable."
FinSubProceso

// Algoritmo principal
Algoritmo Sensor_Temperatura_XD
    Definir temperatura Como Real
    Definir valido Como Logico
	
    Repetir
        temperatura <- LeerTemperatura()
        valido <- TemperaturaEnRango(temperatura)
        Si valido = Falso Entonces
            MostrarAlerta()
        FinSi
    Hasta Que valido = Verdadero
	
    MostrarTemperaturaAceptable(temperatura)
FinAlgoritmo

