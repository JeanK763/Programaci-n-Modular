//Definir Funciones
Funcion placa <- SolicitarPlacaVehiculo(numeroVehiculo)
    Definir placaLocal Como Cadena
    Repetir
        Escribir "Ingrese la placa del vehículo ", numeroVehiculo, " (máximo 6 caracteres):"
        Leer placaLocal
        Si Longitud(placaLocal) > 6 Entonces
            Escribir "ERROR: La placa no puede tener más de 6 caracteres."
        FinSi
    Hasta Que Longitud(placaLocal) <= 6
    placa <- placaLocal
FinFuncion

Funcion hora <- SolicitarHoraIngreso(numeroVehiculo)
    Definir horaLocal Como Entero
    Repetir
        Escribir "Ingrese la hora de ingreso del vehículo ", numeroVehiculo, " (0-23):"
        Leer horaLocal
        Si horaLocal < 0 O horaLocal > 23 Entonces
            Escribir "ERROR: La hora debe estar entre 0 y 23."
        FinSi
    Hasta Que horaLocal >= 0 Y horaLocal <= 23
    hora <- horaLocal
FinFuncion

Funcion resumen <- ActualizarResumenParqueadero(resumenActual, numeroVehiculo, placaVehiculo, horaIngreso)
    Definir nuevoResumen Como Cadena
    nuevoResumen <- resumenActual + "Vehículo " + ConvertirATexto(numeroVehiculo) + ": Placa " + placaVehiculo + " - Hora " + ConvertirATexto(horaIngreso) + " "+"//==//"
    resumen <- nuevoResumen
FinFuncion

//Algoritmo principal
Algoritmo Parqueadero
    Definir cantidadVehiculos, indiceVehiculo, horaIngresoVehiculo Como Entero
    Definir placaVehiculo, resumenGeneral Como Cadena
	
    Escribir "Ingrese el número de vehículos a registrar:"
    Leer cantidadVehiculos
	
    resumenGeneral <- ""
	
    Para indiceVehiculo <- 1 Hasta cantidadVehiculos Con Paso 1 Hacer
        placaVehiculo <- SolicitarPlacaVehiculo(indiceVehiculo)
        horaIngresoVehiculo <- SolicitarHoraIngreso(indiceVehiculo)
        resumenGeneral <- ActualizarResumenParqueadero(resumenGeneral, indiceVehiculo, placaVehiculo, horaIngresoVehiculo)
    FinPara
	
    Escribir "---------------------------------"
    Escribir "Resumen de vehículos registrados:"
    Escribir resumenGeneral
FinAlgoritmo
