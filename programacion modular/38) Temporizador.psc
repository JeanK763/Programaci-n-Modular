//Definir Funciones
Funcion valorPositivo <- LeerValorPositivo
    Definir valorAux Como Entero
    Escribir "Ingrese un entero positivo:"
    Leer valorAux
    Mientras valorAux <= 0 Hacer
        Escribir "Por favor, ingrese un número mayor que cero."
        Leer valorAux
    FinMientras
    valorPositivo <- valorAux
FinFuncion

SubProceso ConteoRegresivo(valorInicial)
    Definir valorLocal Como Entero
    valorLocal <- valorInicial
    Mientras valorLocal >= 0 Hacer
        Escribir valorLocal
        Esperar 1 Segundos
        valorLocal <- valorLocal - 1
    FinMientras
FinSubProceso

SubProceso MostrarMensajeFinal
    Escribir "¡Tiempo cumplido!"
FinSubProceso

// Algoritmo principal
Algoritmo Temporizador_XD
    Definir valor Como Entero
    valor <- LeerValorPositivo()
    ConteoRegresivo(valor)
    MostrarMensajeFinal()
FinAlgoritmo
