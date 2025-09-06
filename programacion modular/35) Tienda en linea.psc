//definir funciones
Funcion precioLocal <- TomarPrecio
    Definir precioAux Como Real
    Escribir "Ingrese el precio del producto:"
    Leer precioAux
    precioLocal <- precioAux
FinFuncion

Funcion cantidadLocal <- TomarCantidad
    Definir cantidadAux Como Real
    Escribir "Ingrese la cantidad deseada:"
    Leer cantidadAux
    cantidadLocal <- cantidadAux
FinFuncion

Funcion costoLocal <- CalcularCosto(precio, cantidad)
    Definir costoAux Como Real
    costoAux <- precio * cantidad
    costoLocal <- costoAux
FinFuncion

//algoritmo principal
Algoritmo Tienda_virtual
    Definir precioProducto, cantidadProducto, costoProducto, totalCompra Como Real
    Definir continuar_ Como Entero   
	
    totalCompra <- 0
    continuar_ <- 1

    Mientras continuar_ = 1 Hacer
        precioProducto <- TomarPrecio
        cantidadProducto <- TomarCantidad
        costoProducto <- CalcularCosto(precioProducto, cantidadProducto)
		
        totalCompra <- totalCompra + costoProducto
		
        Escribir "Costo acumulado: $", totalCompra
        Escribir "¿Desea agregar otro producto? (1=Sí, 0=No):"
        Leer continuar_
    FinMientras
	
    Escribir "El total final es: $", totalCompra
    Escribir "¡Gracias por su compra!"
FinAlgoritmo
