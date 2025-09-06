//Definir funciones y SubProcesos
SubProceso MostrarSaldo(saldo)
    Escribir "Saldo actual: $", saldo
FinSubProceso

Funcion monto <- SolicitarRetiro
    Definir montoAux Como Real
    Escribir "Ingrese el monto a retirar (o 0 para salir):"
    Leer montoAux
    monto <- montoAux
FinFuncion

// Algoritmo principal
Algoritmo Cajero_Automatico
    Definir saldo, retiro Como Real
    saldo <- 1000
	
    Escribir "Bienvenido al Cajero Automático"
    MostrarSaldo(saldo)

    retiro <- -1
    Mientras retiro <> 0 Hacer
        retiro <- SolicitarRetiro
		
        Mientras (retiro > saldo) O (retiro < 0) Hacer
            Escribir "Monto inválido o saldo insuficiente. Intente nuevamente."
            retiro <- SolicitarRetiro()
        FinMientras
		
        Mientras (retiro > 0) Y (retiro <= saldo) Hacer
            saldo <- saldo - retiro
            Escribir "Retiro exitoso."
            MostrarSaldo(saldo)
            retiro <- -1
        FinMientras
    FinMientras
	
    Escribir "Gracias por usar el cajero. Hasta luego."
FinAlgoritmo
