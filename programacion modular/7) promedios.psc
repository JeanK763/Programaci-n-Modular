// Definir Funciones
Funcion promedioMateria1 <- materia1
    Definir nota1_M1, nota2_M1, nota3_M1, promedio_Materia1 Como Real
    Escribir "Digite nota Nº1, materia Nº1: "
    Leer nota1_M1
    Escribir "Digite nota Nº2, materia Nº1: "
    Leer nota2_M1
    Escribir "Digite nota Nº3, materia Nº1: "
    Leer nota3_M1
    promedio_Materia1 <- (nota1_M1 + nota2_M1 + nota3_M1) / 3
    promedioMateria1 <- promedio_Materia1
FinFuncion

Funcion promedioMateria2 <- materia2
    Definir nota1_M2, nota2_M2, nota3_M2, promedio_Materia2 Como Real
    Escribir "Digite nota Nº1, materia Nº2: "
    Leer nota1_M2
    Escribir "Digite nota Nº2, materia Nº2: "
    Leer nota2_M2
    Escribir "Digite nota Nº3, materia Nº2: "
    Leer nota3_M2
    promedio_Materia2 <- (nota1_M2 + nota2_M2 + nota3_M2) / 3
    promedioMateria2 <- promedio_Materia2
FinFuncion

Funcion promedioMateria3 <- materia3
    Definir nota1_M3, nota2_M3, nota3_M3, promedio_Materia3 Como Real
    Escribir "Digite nota Nº1, materia Nº3: "
    Leer nota1_M3
    Escribir "Digite nota Nº2, materia Nº3: "
    Leer nota2_M3
    Escribir "Digite nota Nº3, materia Nº3: "
    Leer nota3_M3
    promedio_Materia3 <- (nota1_M3 + nota2_M3 + nota3_M3) / 3
    promedioMateria3 <- promedio_Materia3
FinFuncion

Funcion promedioGeneralFinal <- calcularPromedioGeneral(prom1, prom2, prom3)
    Definir promedioGeneral Como Real
    promedioGeneral <- (prom1 + prom2 + prom3) / 3
    Escribir "Promedio de la materia Nº1: ", prom1
    Escribir "Promedio de la materia Nº2: ", prom2
    Escribir "Promedio de la materia Nº3: ", prom3
    Escribir "Promedio general: ", promedioGeneral
    promedioGeneralFinal <- promedioGeneral
FinFuncion

// Algoritmo principal
Algoritmo El_promedio
    Definir promedio_M1, promedio_M2, promedio_M3, promedioFinal Como Real
	
    promedio_M1 <- materia1()
    promedio_M2 <- materia2()
    promedio_M3 <- materia3()
	
    promedioFinal <- calcularPromedioGeneral(promedio_M1, promedio_M2, promedio_M3)
FinAlgoritmo