// Definir funciones
Funcion nombre <- leerNombre
    Definir nom Como Cadena
    Escribir "Ingrese su nombre: "
    Leer nom
    nombre <- nom      // Retornar el nombre
FinFuncion

Funcion apellido <- leerApellido
    Definir ape Como Cadena
    Escribir "Ingrese su apellido: "
    Leer ape
    apellido <- ape    // Retornar el apellido
FinFuncion

Funcion saludo <- generarSaludo(nombre, apellido)
    Definir mensaje Como Cadena
    mensaje <- "Buenos días, " + nombre + " " + apellido
    saludo <- mensaje  // Retornar saludo
FinFuncion

// Proceso principal
Algoritmo saludo_modular
    Definir nombre, apellido, saludo Como Cadena
    nombre <- leerNombre()
    apellido <- leerApellido()
    saludo <- generarSaludo(nombre, apellido)
    Escribir saludo
FinAlgoritmo