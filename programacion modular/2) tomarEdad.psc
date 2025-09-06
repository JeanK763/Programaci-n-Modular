// Definir funciones
Funcion edad <- tomarEdad
    Definir edadAux Como Entero
    Escribir "Ingrese su edad: "
    Leer edadAux
    edad <- edadAux   // Retornar la edad
FinFuncion

Funcion mensaje <- imprimirEdad(suEdad)
    Definir imp Como Cadena
    imp <- "Tienes " + ConvertirATexto(suEdad) + " años"
    mensaje <- imp    // Retornar mensaje
FinFuncion

//algoritmo principal
Algoritmo tomarEdad
    Definir edad Como Entero
    Definir mensajeSalida Como Cadena
	
    edad <- tomarEdad()
    mensajeSalida <- imprimirEdad(edad)
	
    // Mostrar resultados
    Escribir mensajeSalida
FinAlgoritmo