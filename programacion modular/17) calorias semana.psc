//definir funciones
Funcion caloriasDelDia <- pedirCalorias(dia)
    Definir caloriasAux Como Real
    Escribir "Ingrese las calorías consumidas en el día ", dia, ":"
    Leer caloriasAux
    caloriasDelDia <- caloriasAux   // Retorna las calorías del día
FinFuncion

Funcion totalCaloriasSemana <- calcularSumaCalorias(c1, c2, c3, c4, c5, c6, c7)
    Definir sumaCalorias Como Real
    sumaCalorias <- c1 + c2 + c3 + c4 + c5 + c6 + c7
    totalCaloriasSemana <- sumaCalorias   // Retorna total semanal
FinFuncion
//algoritmo principal
Algoritmo Calorias_Semana
    Definir calDia1, calDia2, calDia3, calDia4, calDia5, calDia6, calDia7 Como Real
    Definir totalCalorias Como Real
	
    calDia1 <- pedirCalorias(1)
    calDia2 <- pedirCalorias(2)
    calDia3 <- pedirCalorias(3)
    calDia4 <- pedirCalorias(4)
    calDia5 <- pedirCalorias(5)
    calDia6 <- pedirCalorias(6)
    calDia7 <- pedirCalorias(7)
	
    totalCalorias <- calcularSumaCalorias(calDia1, calDia2, calDia3, calDia4, calDia5, calDia6, calDia7)
	
    Escribir "------------------------------------"
    Escribir "La cantidad total de calorías consumidas durante la semana es: ", totalCalorias
FinAlgoritmo
