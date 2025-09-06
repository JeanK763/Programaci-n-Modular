//Definir  Funciones
Funcion nombre <- SolicitarNombreProducto
    Definir nombreProductoLocal Como Cadena
    Escribir "Ingrese el nombre del producto vendido:"
    Leer nombreProductoLocal
    nombre <- nombreProductoLocal
FinFuncion

Funcion cantidad <- SolicitarCantidadProducto
    Definir cantidadLocal Como Entero
    Escribir "Ingrese la cantidad vendida (unidades):"
    Leer cantidadLocal
    cantidad <- cantidadLocal
FinFuncion

Funcion precio <- SolicitarPrecioUnitario
    Definir precioLocal Como Real
    Escribir "Ingrese el precio unitario del producto:"
    Leer precioLocal
    precio <- precioLocal
FinFuncion

Funcion subtotal <- CalcularSubtotal(cantidad, precioUnitario)
    subtotal <- cantidad * precioUnitario
FinFuncion

Funcion resumen <- ActualizarResumen(resumenActual, contador, producto, cantidad, precioUnitario, subtotal)
    Definir resumenActualizado Como Cadena
    resumenActualizado <- resumenActual + ConvertirATexto(contador) + ". " + producto + " | Cantidad: " + ConvertirATexto(cantidad) + " | Precio Unitario: $" + ConvertirATexto(precioUnitario) + " | Subtotal: $" + ConvertirATexto(subtotal) + "//==//"
    resumen <- resumenActualizado
FinFuncion

SubProceso MostrarResumenVentas(resumen, contador, total)
    Escribir ""
    Escribir "Resumen de ventas:"
    Escribir resumen
    Escribir "Número total de productos vendidos: ", ConvertirATexto(contador)
    Escribir "Monto total de ventas: $", ConvertirATexto(total)
FinSubProceso
//algoritmo principal
Algoritmo Tienda
    Definir producto, respuesta Como Cadena
    Definir precioUnitario, subtotal, totalVentas Como Real
    Definir cantidad, contadorVentas Como Entero
    Definir resumenVentas Como Cadena
	
    totalVentas <- 0
    contadorVentas <- 0
    resumenVentas <- ""
    respuesta <- "S"
	
    Escribir "Bienvenido a la tienda"
	
    Mientras respuesta = "S" Hacer
        contadorVentas <- contadorVentas + 1
        producto <- SolicitarNombreProducto()
        cantidad <- SolicitarCantidadProducto()
        precioUnitario <- SolicitarPrecioUnitario()
        subtotal <- CalcularSubtotal(cantidad, precioUnitario)
		
        resumenVentas <- ActualizarResumen(resumenVentas, contadorVentas, producto, cantidad, precioUnitario, subtotal)
        totalVentas <- totalVentas + subtotal
		
        Escribir "¿Desea ingresar otro producto? (S/N):"
        Leer respuesta
        respuesta <- Mayusculas(respuesta)
    FinMientras
	
    MostrarResumenVentas(resumenVentas, contadorVentas, totalVentas)
FinAlgoritmo
