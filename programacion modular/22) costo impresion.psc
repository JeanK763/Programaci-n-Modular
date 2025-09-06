// Entrada: Leer cantidad de páginas
Funcion cantidadPaginas_ <- LeerEntero(mensaje)
    Definir paginasAux Como Entero
    Escribir "Ingrese la ", mensaje, ":"
    Leer paginasAux
    cantidadPaginas_ <- paginasAux
FinFuncion

// Entrada: Leer precio por página
Funcion precioPorPagina_ <- LeerReal(mensaje)
    Definir precioAux Como Real
    Escribir "Ingrese el ", mensaje, ":"
    Leer precioAux
    precioPorPagina_ <- precioAux
FinFuncion

// Procesamiento: Calcular costo total de impresión
Funcion costoTotal_ <- CalcularCostoImpresion(cantidadPaginas, precioUnitario)
    Definir totalAux Como Real
    totalAux <- cantidadPaginas * precioUnitario
    costoTotal_ <- totalAux
FinFuncion

// Salida: Mostrar costo total de impresión
SubProceso MostrarCostoImpresion(costo_)
    Escribir "El costo total de la impresión es: $", costo_
FinSubProceso

// Algoritmo principal
Algoritmo Costo_Impresion
    Definir cantidadPaginas_ Como Entero
    Definir precioUnitario_, costoImpresion_ Como Real
	
    cantidadPaginas_ <- LeerEntero("cantidad de páginas")
    precioUnitario_ <- LeerReal("precio por cada página")
	
    costoImpresion_ <- CalcularCostoImpresion(cantidadPaginas_, precioUnitario_)
	
    MostrarCostoImpresion(costoImpresion_)
FinAlgoritmo
