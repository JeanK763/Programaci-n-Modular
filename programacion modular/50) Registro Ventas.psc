//definir funciones
Funcion resultado <- SolicitarNombreProducto(numeroProducto)
    Definir nombreLocal Como Cadena
    Escribir "Producto ", numeroProducto, ":"
    Escribir "Ingrese el nombre del producto:"
    Leer nombreLocal
    resultado <- nombreLocal
FinFuncion

Funcion precio <- SolicitarPrecioProducto(numeroProducto)
    Definir precioLocal Como Real
    Escribir "Ingrese el precio del producto ", numeroProducto, ":"
    Leer precioLocal
    precio <- precioLocal
FinFuncion

Funcion unidades <- SolicitarCantidadProducto(numeroProducto)
    Definir cantidadLocal Como Entero
    Escribir "Ingrese la cantidad vendida del producto ", numeroProducto, ":"
    Leer cantidadLocal
    unidades <- cantidadLocal
FinFuncion

Funcion subtotal <- CalcularSubtotal(precio, cantidad)
    subtotal <- precio * cantidad
FinFuncion

Funcion resumen <- ActualizarResumen(resumenActual, numeroProducto, producto, cantidad, precio, subtotal)
    resumen <- resumenActual + ConvertirATexto(numeroProducto) + ". " + producto + " | Cantidad: " + ConvertirATexto(cantidad) + " | Precio Unitario: $" + ConvertirATexto(precio) + " | Subtotal: $" + ConvertirATexto(subtotal) + "  //  "
FinFuncion

SubProceso MostrarResumenVenta(resumen, total)
    Escribir ""
    Escribir "Resumen de la venta:"
    Escribir "----------------------"
    Escribir resumen
    Escribir "Total de ventas: $", ConvertirATexto(total)
FinSubProceso
//algoritmo principal
Algoritmo Registro_Ventas_XD
    Definir numeroProductos, i, cantidad Como Entero
    Definir producto, resumenVenta Como Cadena
    Definir precio, subtotal, totalVentas Como Real
	
    totalVentas <- 0
    resumenVenta <- ""
	
    Escribir "¿Cuántos productos desea registrar en la venta?"
    Leer numeroProductos
	
    Para i <- 1 Hasta numeroProductos Con Paso 1
        producto <- SolicitarNombreProducto(i)
        precio <- SolicitarPrecioProducto(i)
        cantidad <- SolicitarCantidadProducto(i)
		
        subtotal <- CalcularSubtotal(precio, cantidad)
        totalVentas <- totalVentas + subtotal
		
        resumenVenta <- ActualizarResumen(resumenVenta, i, producto, cantidad, precio, subtotal)
    FinPara
	
    MostrarResumenVenta(resumenVenta, totalVentas)
FinAlgoritmo
