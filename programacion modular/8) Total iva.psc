// Definición de funciones:
Funcion precioUnitario <- obtenerPrecioUnitario
    Definir precioAux Como Real
    Escribir "Ingrese precio unitario:"
    Leer precioAux
    precioUnitario <- precioAux   // Retornar valor
FinFuncion

Funcion cantidadProductos <- obtenerCantidadProductos
    Definir cantidadAux Como Real
    Escribir "Ingrese cantidad de productos:"
    Leer cantidadAux
    cantidadProductos <- cantidadAux   // Retornar valor
FinFuncion

Funcion subtotal <- calcularSubtotal(precioUnitario, cantidadProductos)
    Definir subtotalAux Como Real
    subtotalAux <- precioUnitario * cantidadProductos
    subtotal <- subtotalAux   // Retornar valor
FinFuncion

Funcion valorIVA <- calcularIVA(subtotal)
    Definir ivaAux Como Real
    ivaAux <- subtotal * 0.19
    valorIVA <- ivaAux        // Retornar valor
FinFuncion

Funcion totalConIVA <- calcularTotalConIVA(subtotal, valorIVA)
    Definir totalAux Como Real
    totalAux <- subtotal + valorIVA
    totalConIVA <- totalAux   // Retornar valor
FinFuncion

// Algoritmo principal
Algoritmo Total_Iva
    Definir precio, cantidad, subtotal, iva, total_con_iva Como Real
	
    precio <- obtenerPrecioUnitario()
    cantidad <- obtenerCantidadProductos()
    subtotal <- calcularSubtotal(precio, cantidad)
    iva <- calcularIVA(subtotal)
    total_con_iva <- calcularTotalConIVA(subtotal, iva)
	
    Escribir "Total sin IVA: ", subtotal
    Escribir "IVA (19%): ", iva
    Escribir "Total con IVA: ", total_con_iva
FinAlgoritmo