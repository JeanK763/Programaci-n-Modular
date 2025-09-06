//Definir Funciones
Funcion numero <- SolicitarNumeroPositivo
    Definir entradaTexto Como Cadena
    Definir entradaNumero Como Real
    Repetir
        Escribir "Ingrese un número mayor que cero:"
        Leer entradaTexto
        entradaNumero <- ConvertirANumero(entradaTexto)
        Si entradaNumero <= 0 Entonces
            Escribir "Debe ingresar un número mayor que cero."
        FinSi
    Hasta Que entradaNumero > 0
    numero <- entradaNumero
FinFuncion

Funcion numero <- SolicitarNumeroValido(numeroIndice)
    Definir entradaTexto Como Cadena
    Definir numeroValido Como Real
    Repetir
        Escribir "Ingrese el número ", numeroIndice, ":"
        Leer entradaTexto
        numeroValido <- ConvertirANumero(entradaTexto)
        Si numeroValido = 0 Y entradaTexto <> "0" Entonces
            Escribir "Entrada inválida. Eso no es un número."
        FinSi
    Hasta Que numeroValido <> 0 O entradaTexto = "0"
    numero <- numeroValido
FinFuncion

//Algoritmo principal
Algoritmo Suma
    Definir cantidadNumeros, contador Como Entero
    Definir valorActual, sumaTotal Como Real
	
    sumaTotal <- 0
	
    Escribir "¿Cuántos números va a ingresar?"
    cantidadNumeros <- SolicitarNumeroPositivo()
	
    Para contador <- 1 Hasta cantidadNumeros Hacer
        valorActual <- SolicitarNumeroValido(contador)
        sumaTotal <- sumaTotal + valorActual
    FinPara
	
    Escribir ""
    Escribir "La suma total es: ", sumaTotal
FinAlgoritmo
