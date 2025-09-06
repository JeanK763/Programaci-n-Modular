// Definir Funciones
Funcion suma <- sumarCinco
    Definir suma, num Como Entero
    suma <- 0
    Para i <- 1 Hasta 5 Hacer
        Escribir "Ingrese el sumando Nº ", i, ": "
        Leer num
        suma <- suma + num
    FinPara
    // Retornar el resultado de la suma
    suma <- suma
FinFuncion

// Algoritmo principal
Algoritmo sumar_Cinco_Numeros
    Definir sumaTotal Como Entero
    sumaTotal <- sumarCinco()
    Escribir "La suma de los 5 números es: ", sumaTotal
FinAlgoritmo