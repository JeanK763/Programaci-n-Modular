//definir Funciones
Funcion añoActual <- solicitarAñoActual
    Definir añoIngresado Como Entero
    Escribir "Digite el año actual:"
    Leer añoIngresado
    añoActual <- añoIngresado     // Retornar año actual
FinFuncion

Funcion añoNacimiento <- solicitarAñoNacimiento(descripcionPersona)
    Definir añoNacIngresado Como Entero
    Escribir "Digite el año de nacimiento de la ", descripcionPersona, " persona:"
    Leer añoNacIngresado
    añoNacimiento <- añoNacIngresado   // Retornar año nacimiento
FinFuncion

Funcion edad_ <- calcularEdad(añoActual, añoNacimiento)
    Definir edadCalculada Como Entero
    edadCalculada <- añoActual - añoNacimiento
    edad_ <- edadCalculada    // Retornar edad
FinFuncion

// Algoritmo principal 
Algoritmo calcularEdadDeTresPersonas
    Definir añoActual, añoNacPersona1, añoNacPersona2, añoNacPersona3 Como Entero
    Definir edadPersona1_, edadPersona2_, edadPersona3_ Como Entero
	
    añoActual <- solicitarAñoActual()
    añoNacPersona1 <- solicitarAñoNacimiento("primera")
    edadPersona1_ <- calcularEdad(añoActual, añoNacPersona1)
	
    añoNacPersona2 <- solicitarAñoNacimiento("segunda")
    edadPersona2_ <- calcularEdad(añoActual, añoNacPersona2)
	
    añoNacPersona3 <- solicitarAñoNacimiento("tercera")
    edadPersona3_ <- calcularEdad(añoActual, añoNacPersona3)
	
    Escribir "La edad de la primera persona es: ", edadPersona1_, " años."
    Escribir "La edad de la segunda persona es: ", edadPersona2_, " años."
    Escribir "La edad de la tercera persona es: ", edadPersona3_, " años."
FinAlgoritmo
