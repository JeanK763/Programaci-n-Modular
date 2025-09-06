// Funciones 
Funcion costo <- ElegirComida(precioHamburguesa, precioPizza)
    Definir eleccion Como Entero
    Definir costoTemp Como Real
	
    Escribir "Por favor, elija un plato de comida (1 o 2):"
    Leer eleccion
	
    Segun eleccion Hacer
        1: costoTemp <- precioHamburguesa
        2: costoTemp <- precioPizza
        De Otro Modo:
            Escribir "Opción inválida, se asigna $0"
            costoTemp <- 0
    FinSegun
	
    costo <- costoTemp
FinFuncion

Funcion costo <- ElegirBebida(precioRefresco, precioAgua)
    Definir eleccion Como Entero
    Definir costoTemp Como Real
	
    Escribir "Ahora, elija una bebida (1 o 2):"
    Leer eleccion
	
    Segun eleccion Hacer
        1: costoTemp <- precioRefresco
        2: costoTemp <- precioAgua
        De Otro Modo:
            Escribir "Opción inválida, se asigna $0"
            costoTemp <- 0
    FinSegun
	
    costo <- costoTemp
FinFuncion

Funcion desc <- CalcularDescuento(subtotal)
    Definir metodoPago Como Entero
    Definir descuentoTemp Como Real
	
    Escribir "Seleccione su método de pago:"
    Escribir "1. Efectivo (10% de descuento)"
    Escribir "2. Tarjeta de Crédito (sin descuento)"
    Escribir "3. Cheque (sin descuento)"
    Leer metodoPago
	
    Segun metodoPago Hacer
        1: descuentoTemp <- subtotal * 0.10
        2: descuentoTemp <- 0
        3: descuentoTemp <- 0
        De Otro Modo:
            Escribir "Método no válido. No se aplicará descuento."
            descuentoTemp <- 0
    FinSegun
	
    desc <- descuentoTemp
FinFuncion

SubProceso MostrarRecibo(subtotal, descuento, totalFinal)
    Escribir ""
    Escribir "============= RECIBO ============="
    Escribir "Subtotal: ............. $", subtotal
    Escribir "Descuento aplicado: ... $", descuento
    Escribir "TOTAL A PAGAR: ........ $", totalFinal
    Escribir "=================================="
    Escribir "¡Gracias por su compra!"
FinSubProceso

// Algoritmo Principal
Algoritmo Menu_Restaurante
	
    Definir precioHamburguesa, precioPizza, precioRefresco, precioAgua Como Real
    Definir costoComida, costoBebida, subtotal, descuento, totalFinal Como Real
	
    // Inicializar precios
    precioHamburguesa <- 8.50
    precioPizza <- 10.00
    precioRefresco <- 1.50
    precioAgua <- 1.00
	
    // Mostrar menú
    Escribir "--- ¡Bienvenido a nuestro Restaurante! ---"
    Escribir "--- MENÚ ---"
    Escribir "Comida:"
    Escribir "1. Hamburguesa ..... $", precioHamburguesa
    Escribir "2. Pizza ........... $", precioPizza
    Escribir "Bebidas:"
    Escribir "1. Refresco ........ $", precioRefresco
    Escribir "2. Agua ............ $", precioAgua
    Escribir ""
	
    // Llamar funciones
    costoComida <- ElegirComida(precioHamburguesa, precioPizza)
    costoBebida <- ElegirBebida(precioRefresco, precioAgua)
	
    // Calcular subtotal
    subtotal <- costoComida + costoBebida
    Escribir ""
    Escribir "Subtotal a pagar: $", subtotal
	
    // Calcular descuento
    descuento <- CalcularDescuento(subtotal)
	
    // Calcular total final
    totalFinal <- subtotal - descuento
	
    // Mostrar recibo
    MostrarRecibo(subtotal, descuento, totalFinal)
FinAlgoritmo
