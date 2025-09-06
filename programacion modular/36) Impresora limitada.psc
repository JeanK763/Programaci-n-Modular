//Definir Funciones
Funcion paginasLocal <- TomarPaginas
    Definir paginasAux Como Entero
    Escribir "Ingrese páginas a imprimir:"
    Leer paginasAux
    paginasLocal <- paginasAux
FinFuncion

Funcion disponible <- HaySuficientePapel(hojasDisponibles, paginasSolicitadas)
    Definir resultadoAux Como Logico
    resultadoAux <- paginasSolicitadas <= hojasDisponibles
    disponible <- resultadoAux
FinFuncion

SubProceso MostrarEstado(paginasImpresas, hojasRestantes, estadoTexto)
    Definir paginasAux, hojasAux Como Entero
    Definir estadoAux Como Caracter
    
    paginasAux <- paginasImpresas
    hojasAux <- hojasRestantes
    estadoAux <- estadoTexto
	
    Si estadoAux = "exito" Entonces
        Escribir "Se han impreso ", paginasAux, " páginas."
        Escribir "Hojas restantes: ", hojasAux
    SiNo
        Escribir "No hay suficientes hojas. Solo quedan ", hojasAux, " hojas."
    FinSi
FinSubProceso

// Algoritmo principal
Algoritmo Impresora_limitada
    Definir hojasDisponibles, paginasParaImprimir Como Entero
    hojasDisponibles <- 100
	
    Escribir "El total de hojas disponibles es de: ", hojasDisponibles
	
    Mientras hojasDisponibles > 0 Hacer
        paginasParaImprimir <- TomarPaginas
		
        Si HaySuficientePapel(hojasDisponibles, paginasParaImprimir) Entonces
            hojasDisponibles <- hojasDisponibles - paginasParaImprimir
            MostrarEstado(paginasParaImprimir, hojasDisponibles, "exito")
        SiNo
            MostrarEstado(0, hojasDisponibles, "error")
        FinSi
    FinMientras
	
    Escribir "Ya no quedan hojas disponibles. Fin de impresión."
FinAlgoritmo
