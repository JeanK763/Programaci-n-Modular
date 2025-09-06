// Definir Funciones
Funcion valor_ <- solicitarValor(mensaje)
    Definir valorAux Como Real
    Escribir mensaje
    Leer valorAux
    valor_ <- valorAux   // Retornar el valor ingresado
FinFuncion

Funcion gananciaNeta <- calcularGanancia(ingresoTotal, gastoTotal)
    Definir gananciaCalculada Como Real
    gananciaCalculada <- ingresoTotal - gastoTotal
    gananciaNeta <- gananciaCalculada    // Retornar ganancia neta
FinFuncion

// Algoritmo principal
Algoritmo calcular_Ganancia_
    Definir ingresoTotal, gastoTotal, gananciaNeta Como Real
	
    ingresoTotal <- solicitarValor("Digite el ingreso total:")
    gastoTotal <- solicitarValor("Digite el gasto total:")
	
    gananciaNeta <- calcularGanancia(ingresoTotal, gastoTotal)
	
    Escribir "La ganancia neta es: ", gananciaNeta
FinAlgoritmo
