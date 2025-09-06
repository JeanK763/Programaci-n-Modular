//Definir Funciones
Funcion secretoLocal <- GenerarNumeroSecreto
    Definir numeroAux Como Entero
    numeroAux <- Aleatorio(1, 100)
    secretoLocal <- numeroAux
FinFuncion

Funcion intentoLocal <- TomarIntento
    Definir intentoAux Como Entero
    Escribir "Ingresa tu intento:"
    Leer intentoAux
    intentoLocal <- intentoAux
FinFuncion

SubProceso MostrarPistas(intentoLocal, secretoLocal)
    Si intentoLocal < secretoLocal Entonces
        Escribir "El número secreto es MAYOR."
    Sino
        Escribir "El número secreto es MENOR."
    FinSi
FinSubProceso

SubProceso MostrarMensajeGano(secretoLocal)
    Escribir "¡Felicidades! Adivinaste el número correcto: ", secretoLocal
FinSubProceso

// Algoritmo principal
Algoritmo Juego_Adivinanza_XD
    Definir secreto, intento Como Entero
    
    secreto <- GenerarNumeroSecreto()
    
    Escribir "JUEGO DE ADIVINANZA"
    Escribir "He pensado en un número entre 1 y 100."
    Escribir "¡Intenta adivinarlo!"
    
    intento <- TomarIntento()
    
    Mientras intento <> secreto Hacer
        MostrarPistas(intento, secreto)
        intento <- TomarIntento()
    FinMientras
    
    MostrarMensajeGano(secreto)
FinAlgoritmo
