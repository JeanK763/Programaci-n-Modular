//  Leer monto de un servicio 
Funcion monto_ <- LeerServicio(nombreServicio)
    Definir montoAux Como Real
    Escribir "Ingrese el monto a pagar por el servicio de ", nombreServicio, ":"
    Leer montoAux
    monto_ <- montoAux  // Retorna el monto con guion bajo para evitar conflicto
FinFuncion

// Procesamiento
Funcion suma_ <- CalcularTotal(a, b, c)
    Definir sumaAux Como Real
    sumaAux <- a + b + c
    suma_ <- sumaAux  // Retorna la suma con guion bajo
FinFuncion

// Mostrar el total
SubProceso MostrarTotal(total_)
    Escribir ""
    Escribir "El total a pagar por los tres servicios es: $", total_
FinSubProceso

// Algoritmo Principal
Algoritmo totalServicios
    // Variables principales
    Definir luz_, agua_, internet_, total_ Como Real
    // lectura
    luz_ <- LeerServicio("LUZ")
    agua_ <- LeerServicio("AGUA")
    internet_ <- LeerServicio("INTERNET")
    // Procesamiento 
    total_ <- CalcularTotal(luz_, agua_, internet_)
    //Mostrar resultados
    MostrarTotal(total_)
FinAlgoritmo
