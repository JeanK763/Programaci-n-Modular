//definir funciones
Funcion horasTrabajadas <- solicitarHorasTrabajadas
    Definir horasIngresadas Como Real
    Escribir "Digite la cantidad de horas trabajadas:"
    Leer horasIngresadas
    horasTrabajadas <- horasIngresadas  // Retornar horas
FinFuncion

Funcion tarifaHora <- solicitarTarifaPorHora
    Definir tarifaIngresada Como Real
    Escribir "Digite la tarifa por hora:"
    Leer tarifaIngresada
    tarifaHora <- tarifaIngresada    // Retornar tarifa
FinFuncion

Funcion costoTotal <- calcularCostoTotal(horasTrabajadas, tarifaPorHora)
    Definir costoCalculado Como Real
    costoCalculado <- horasTrabajadas * tarifaPorHora
    costoTotal <- costoCalculado    // Retornar costo total
FinFuncion

// Algoritmo principal
Algoritmo Costo_X_Tiempo
    Definir horasTrabajadas, tarifaPorHora, costoTotal Como Real
	
    horasTrabajadas <- solicitarHorasTrabajadas()
    tarifaPorHora <- solicitarTarifaPorHora()
    costoTotal <- calcularCostoTotal(horasTrabajadas, tarifaPorHora)
	
    Escribir "El costo total por ", horasTrabajadas, " horas es: $", costoTotal
FinAlgoritmo
