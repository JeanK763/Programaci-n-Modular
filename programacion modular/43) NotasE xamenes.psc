//Definir Funciones
Funcion notaIngresada <- SolicitarNotaExamen
    Definir notaIngresada Como Real
    Escribir "Ingrese la nota del examen (0-100):"
    Leer notaIngresada
FinFuncion

Funcion promedioCalculado <- CalcularPromedio(sumaTotalNotas, cantidadNotas)
    Definir promedioCalculado Como Real
    Si cantidadNotas > 0 Entonces
        promedioCalculado <- sumaTotalNotas / cantidadNotas
    SiNo
        promedioCalculado <- 0
    FinSi
FinFuncion

SubProceso MostrarResultadoFinal(cantidadNotas, promedioNotas)
    Escribir "Número de notas ingresadas: ", cantidadNotas
    Escribir "Promedio de notas: ", promedioNotas
    Si promedioNotas >= 60 Entonces
        Escribir "Resultado final: APROBADO"
    SiNo
        Escribir "Resultado final: REPROBADO"
    FinSi
FinSubProceso
//algoritmo principal
Algoritmo Notas_Examenes_XD
    Definir sumaNotasTotales Como Real
    Definir promedioNotas Como Real
    Definir notaActual Como Real
    Definir cantidadNotasIngresadas Como Entero
    Definir continuarCaptura Como Caracter
	
    sumaNotasTotales <- 0
    cantidadNotasIngresadas <- 0
    continuarCaptura <- "S"
	
    Repetir
        notaActual <- SolicitarNotaExamen()
        sumaNotasTotales <- sumaNotasTotales + notaActual
        cantidadNotasIngresadas <- cantidadNotasIngresadas + 1
        Escribir "¿Desea ingresar otra nota? (S/N):"
        Leer continuarCaptura
        continuarCaptura <- Mayusculas(continuarCaptura)
    Hasta Que continuarCaptura <> "S"
	
    promedioNotas <- CalcularPromedio(sumaNotasTotales, cantidadNotasIngresadas)
	
    Si cantidadNotasIngresadas > 0 Entonces
        MostrarResultadoFinal(cantidadNotasIngresadas, promedioNotas)
    SiNo
        Escribir "No se ingresó ninguna nota."
    FinSi
FinAlgoritmo
