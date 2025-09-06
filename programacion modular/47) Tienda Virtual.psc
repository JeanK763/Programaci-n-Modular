//Definir Funciones
Funcion nombre <- SolicitarNombreProducto(numeroProducto)
    Definir nombreLocal Como Cadena
    Escribir "Ingrese el nombre del producto ", numeroProducto, ":"
    Leer nombreLocal
    nombre <- nombreLocal
FinFuncion

Funcion precio <- SolicitarPrecioProducto(numeroProducto)
    Definir precioLocal Como Real
    Escribir "Ingrese el precio del producto ", numeroProducto, ":"
    Leer precioLocal
    precio <- precioLocal
FinFuncion

Funcion resumen <- ActualizarResumen(resumenActual, numeroProducto, producto, precio)
    Definir nuevoResumen Como Cadena
    nuevoResumen <- resumenActual + ConvertirATexto(numeroProducto) + ". " + producto + " - $" + ConvertirATexto(precio) + "  //==//  "
    resumen <- nuevoResumen
FinFuncion

SubProceso MostrarCarrito(resumen, total)
    Escribir ""
    Escribir "Productos en el carrito:"
    Escribir "-------------------------"
    Escribir resumen
    Escribir "TOTAL DE LA COMPRA: $", ConvertirATexto(total)
    Escribir "Gracias por su compra."
FinSubProceso
//algoritmo principal
Algoritmo Tienda_Virtual_XD
    Definir producto Como Cadena
    Definir precio, totalCompra Como Real
    Definir numeroProductos, i Como Entero
    Definir resumenProductos Como Cadena
	
    totalCompra <- 0
    resumenProductos <- ""
	
    Escribir "¿Cuántos productos desea comprar?"
    Leer numeroProductos
	
    Para i <- 1 Hasta numeroProductos Con Paso 1 Hacer
        producto <- SolicitarNombreProducto(i)
        precio <- SolicitarPrecioProducto(i)
		
        totalCompra <- totalCompra + precio  // Acumulador
		
        resumenProductos <- ActualizarResumen(resumenProductos, i, producto, precio)
    FinPara
	
    MostrarCarrito(resumenProductos, totalCompra)
FinAlgoritmo
