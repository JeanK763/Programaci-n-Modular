//definir funciones
Funcion temperaturaIngresada <- LeerReal(descripcionTemperatura)
    Definir temperaturaAux Como Real
    Escribir "Ingrese la ", descripcionTemperatura, ":"
    Leer temperaturaAux
    temperaturaIngresada <- temperaturaAux
FinFuncion

Funcion temperaturaValida <- ValidarTemperatura(temperatura)
    Definir esValida Como Logico
    Si (temperatura >= 12) Y (temperatura <= 38) Entonces
        esValida <- Verdadero
    SiNo
        esValida <- Falso
    FinSi
    temperaturaValida <- esValida
FinFuncion

SubProceso MostrarResultado(temperatura, esValida)
    Si esValida Entonces
        Escribir "La temperatura de ", temperatura, " °C es normal."
    SiNo
        Escribir "ALERTA: La temperatura de ", temperatura, " °C está fuera del rango (12-38 °C)."
    FinSi
FinSubProceso

//Algoritmo principal
Algoritmo umbral
    Definir temperaturaActual Como Real
    Definir esTemperaturaValida Como Logico
	
    // Leer la temperatura actual
    temperaturaActual <- LeerReal("temperatura actual (°C)")
	
    // Validar temperatura
    esTemperaturaValida <- ValidarTemperatura(temperaturaActual)
	
    // Mostrar resultado 
    MostrarResultado(temperaturaActual, esTemperaturaValida)
FinAlgoritmo
