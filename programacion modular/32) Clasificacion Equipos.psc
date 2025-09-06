//definir funciones
Funcion equipo <- SolicitarEquipo(tipoEquipo)
    Definir equipoAux Como Caracter
    Escribir "Ingresa el equipo ", tipoEquipo, " (1, 2, 3 o 4):"
    Leer equipoAux
    equipo <- equipoAux
FinFuncion

Funcion resultado <- SolicitarResultado
    Definir resultadoAux Como Caracter
    Escribir "Ingresa el resultado del equipo local (ganado, perdido, empatado):"
    Leer resultadoAux
    resultado <- resultadoAux
FinFuncion

SubProceso AsignarPuntos(equipoLocal, equipoVisitante, resultado, puntos1 Por Referencia, puntos2 Por Referencia, puntos3 Por Referencia, puntos4 Por Referencia)
	
    Segun resultado Hacer
        "ganado":
            Escribir "El equipo ", equipoLocal, " gana 3 puntos."
            Segun equipoLocal Hacer
                "1": puntos1 <- puntos1 + 3
                "2": puntos2 <- puntos2 + 3
                "3": puntos3 <- puntos3 + 3
                "4": puntos4 <- puntos4 + 3
            FinSegun
			
        "perdido":
            Escribir "El equipo ", equipoVisitante, " gana 3 puntos."
            Segun equipoVisitante Hacer
                "1": puntos1 <- puntos1 + 3
                "2": puntos2 <- puntos2 + 3
                "3": puntos3 <- puntos3 + 3
                "4": puntos4 <- puntos4 + 3
            FinSegun
			
        "empatado":
            Escribir "Los equipos ", equipoLocal, " y ", equipoVisitante, " ganan 1 punto cada uno."
            Segun equipoLocal Hacer
                "1": puntos1 <- puntos1 + 1
                "2": puntos2 <- puntos2 + 1
                "3": puntos3 <- puntos3 + 1
                "4": puntos4 <- puntos4 + 1
            FinSegun
            Segun equipoVisitante Hacer
                "1": puntos1 <- puntos1 + 1
                "2": puntos2 <- puntos2 + 1
                "3": puntos3 <- puntos3 + 1
                "4": puntos4 <- puntos4 + 1
            FinSegun
			
        De Otro Modo:
            Escribir "Resultado no válido. No se sumaron puntos."
    FinSegun
FinSubProceso

SubProceso MostrarClasificacion(p1, p2, p3, p4)
    Escribir "================================="
    Escribir "      CLASIFICACIÓN FINAL        "
    Escribir "================================="
    Escribir " Equipo        |   Puntos      "
    Escribir "---------------------------------"
    Escribir " Equipo 1      |   ", p1
    Escribir " Equipo 2      |   ", p2
    Escribir " Equipo 3      |   ", p3
    Escribir " Equipo 4      |   ", p4
    Escribir "================================="
FinSubProceso

// Algoritmo principal
Algoritmo Clasificacion_Equipos
    Definir puntos1, puntos2, puntos3, puntos4 Como Entero
    Definir equipoLocal, equipoVisitante, resultado Como Caracter
    Definir i, numPartidos Como Entero
	
    puntos1 <- 0
    puntos2 <- 0
    puntos3 <- 0
    puntos4 <- 0
	
    Escribir "Ingrese el número de partidos a registrar:"
    Leer numPartidos
	
    Para i <- 1 Hasta numPartidos Hacer
        equipoLocal <- SolicitarEquipo("local")
        equipoVisitante <- SolicitarEquipo("visitante")
        resultado <- SolicitarResultado()
		
	AsignarPuntos(equipoLocal, equipoVisitante, resultado, puntos1, puntos2, puntos3, puntos4)
    FinPara
	
    MostrarClasificacion(puntos1, puntos2, puntos3, puntos4)
FinAlgoritmo
