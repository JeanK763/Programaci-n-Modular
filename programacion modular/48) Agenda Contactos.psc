//Definir Funciones
Funcion nombre <- SolicitarNombreContacto(numeroContacto)
    Definir nombreLocal Como Cadena
    Escribir "Contacto ", numeroContacto, ":"
    Escribir "Ingrese el nombre:"
    Leer nombreLocal
    nombre <- nombreLocal
FinFuncion

Funcion telefono <- SolicitarTelefonoContacto(numeroContacto)
    Definir telefonoLocal Como Cadena
    Escribir "Contacto ", numeroContacto, ":"
    Escribir "Ingrese el número de teléfono:"
    Leer telefonoLocal
    telefono <- telefonoLocal
FinFuncion

Funcion resumen <- ActualizarResumenContactos(resumenActual, numeroContacto, nombre, telefono)
    Definir resumenActualizado Como Cadena
    resumenActualizado <- resumenActual + ConvertirATexto(numeroContacto) + ". Nombre: " + nombre + " | Teléfono: " + telefono + "\n"
    resumen <- resumenActualizado
FinFuncion

//algoritmo principal
Algoritmo Agenda_Contactos_XD
    Definir cantidadContactos, contador Como Entero
    Definir nombreContacto, telefonoContacto, resumenContactos Como Cadena
	
    Escribir "¿Cuántos contactos desea registrar?"
    Leer cantidadContactos
	
    resumenContactos <- ""
	
    Para contador <- 1 Hasta cantidadContactos Con Paso 1 Hacer
        nombreContacto <- SolicitarNombreContacto(contador)
        telefonoContacto <- SolicitarTelefonoContacto(contador)
        resumenContactos <- ActualizarResumenContactos(resumenContactos, contador, nombreContacto, telefonoContacto)
    FinPara
	
    Escribir ""
    Escribir "Lista de contactos registrados:"
    Escribir "-------------------------------"
    Escribir resumenContactos
FinAlgoritmo
