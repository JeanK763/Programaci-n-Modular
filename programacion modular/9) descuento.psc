// Definir funciones
Funcion precio <- solicitarPrecioOriginal
    Definir precioAux Como Real
    Escribir "Digite el precio original del producto:"
    Leer precioAux
    precio <- precioAux   // Retornar valor
FinFuncion

Funcion porcentaje <- solicitarPorcentajeDescuento
    Definir porcentajeAux Como Real
    Escribir "Digite el porcentaje de descuento:"
    Leer porcentajeAux
    porcentaje <- porcentajeAux  // Retornar valor
FinFuncion

Funcion descuento <- calcularValorDescuento(precioOriginal, porcentajeDescuento)
    Definir descuentoAux Como Real
    descuentoAux <- precioOriginal * (porcentajeDescuento / 100)
    descuento <- descuentoAux    // Retornar valor
FinFuncion

Funcion finalProducto <- calcularPrecioFinal(precioOriginal, valorDescuento)
    Definir finalProdAux Como Real
    finalProdAux <- precioOriginal - valorDescuento
    finalProducto <- finalProdAux  // Retornar valor
FinFuncion

// Algoritmo principal
Algoritmo calcular_Descuento 
    Definir precioOriginal, porcentajeDescuento, valorDescuento, precioFinal Como Real
	
    // Tomar datos
    precioOriginal <- solicitarPrecioOriginal()
    porcentajeDescuento <- solicitarPorcentajeDescuento()
	
    // Procesar datos
    valorDescuento <- calcularValorDescuento(precioOriginal, porcentajeDescuento)
    precioFinal <- calcularPrecioFinal(precioOriginal, valorDescuento)
	
    // Mostrar resultados
    Escribir "Descuento aplicado: $", valorDescuento
    Escribir "Precio final: $", precioFinal
FinAlgoritmo