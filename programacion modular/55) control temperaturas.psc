Funcion temp <- leerTemperatura(indice)
    Definir tempAux Como Real
    Escribir "Ingrese la temperatura del sensor en habitación ", indice, ": "
    Leer tempAux
	temp<-tempAux
    
FinFuncion

SubProceso evaluarTemperatura(indice, temp, umbral_min, umbral_max)
    Si temp >= umbral_min Y temp <= umbral_max Entonces
        Escribir "Temperatura adecuada en habitación ", indice
    Sino
        Escribir "Temperatura fuera del umbral en habitación ", indice
        Escribir "Alerta activada en habitación ", indice
    FinSi
FinSubProceso

Algoritmo control_temperaturas
    Definir N_habitaciones, i Como Entero
    Definir temp_max, temp_min, temperatura Como Real
	
    Escribir "Digite el número de habitaciones: "
    Leer N_habitaciones
    Escribir "Ingrese la temperatura máxima del umbral: "
    Leer temp_max
    Escribir "Ingrese la temperatura mínima del umbral: "
    Leer temp_min
	
    Para i <- 1 Hasta N_habitaciones Con Paso 1 Hacer
        temperatura <- leerTemperatura(i)
        evaluarTemperatura(i, temperatura, temp_min, temp_max)
    FinPara
FinAlgoritmo

