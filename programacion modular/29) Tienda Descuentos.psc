// --- Funciones de lectura ---
Funcion textoIngresado <- LeerTexto(etiqueta)
    Definir textoAux Como Caracter
    Escribir "Por favor, ingrese ", etiqueta, ":"
    Leer textoAux
    textoIngresado <- textoAux
FinFuncion

Funcion numeroEntero <- LeerEntero(etiqueta)
    Definir numeroAux Como Entero
    Escribir "Por favor, ingrese ", etiqueta, ":"
    Leer numeroAux
    numeroEntero <- numeroAux
FinFuncion

// --- Función para obtener precio base según tipo producto ---
Funcion precioBase <- ObtenerPrecioBase(tipo_producto)
    Segun Mayusculas(tipo_producto) Hacer
        "A": precioBase <- 15.50
        "V": precioBase <- 40.00
        "E": precioBase <- 250.75
        De Otro Modo: precioBase <- -1
    FinSegun
FinFuncion

// --- Función para obtener porcentaje descuento según tipo producto ---
Funcion porcentajeDescuento <- ObtenerPorcentajeDescuento(tipo_producto)
    Segun Mayusculas(tipo_producto) Hacer
        "A": porcentajeDescuento <- 0.10
        "V": porcentajeDescuento <- 0.05
        "E": porcentajeDescuento <- 0.0
        De Otro Modo: porcentajeDescuento <- -1
    FinSegun
FinFuncion

// --- Función para validar tipo producto ---
Funcion esProductoValido <- ValidarProducto(tipo_producto)
    esProductoValido <- (ObtenerPrecioBase(tipo_producto) <> -1)
FinFuncion

// --- Función para calcular subtotal ---
Funcion subtotalProducto <- CalcularSubtotal(cantidad, precio_base)
    subtotalProducto <- cantidad * precio_base
FinFuncion

// --- Función para calcular descuento ---
Funcion montoDescuento <- CalcularDescuento(subtotal, porcentaje_descuento)
    montoDescuento <- subtotal * porcentaje_descuento
FinFuncion

// --- Función para calcular total ---
Funcion costoTotal <- CalcularCostoTotal(subtotal, descuento)
    costoTotal <- subtotal - descuento
FinFuncion

// --- Subproceso muestra resumen ---
SubProceso MostrarResumen(costoSinDescuento, descuentoAplicado, costoTotal, porcentajeDescuento)
    Escribir "" // Línea en blanco para separar
    Escribir "------ RESUMEN DE SU COMPRA ------"
    Escribir "Costo sin descuento: $", costoSinDescuento
    Escribir "Descuento aplicado (", porcentajeDescuento * 100, "%): $", descuentoAplicado
    Escribir "------------------------------------"
    Escribir "COSTO TOTAL A PAGAR: $", costoTotal
FinSubProceso

// --- Algoritmo principal ---
Algoritmo TiendaDescuentos_Corregido
    Definir tipo_producto Como Caracter
    Definir cantidad Como Entero
    Definir precio_base, costo_sin_descuento, porcentaje_descuento, monto_descuento, costo_total Como Real
    Definir datos_validos Como Logico
	
    Escribir "------ BIENVENIDO A LA TIENDA ------"
    Escribir "Tipos de producto disponibles:"
    Escribir " (A) Alimentos"
    Escribir " (V) Vestimenta"
    Escribir " (E) Electrónicos"
    Escribir "------------------------------------"
	
    tipo_producto <- LeerTexto("tipo de producto que desea comprar (A, V o E)")
    cantidad <- LeerEntero("cantidad de unidades que desea llevar")
	
    Si cantidad > 0 Entonces
        datos_validos <- ValidarProducto(tipo_producto)
        Si datos_validos Entonces
            precio_base <- ObtenerPrecioBase(tipo_producto)
            porcentaje_descuento <- ObtenerPorcentajeDescuento(tipo_producto)
            costo_sin_descuento <- CalcularSubtotal(cantidad, precio_base)
            monto_descuento <- CalcularDescuento(costo_sin_descuento, porcentaje_descuento)
            costo_total <- CalcularCostoTotal(costo_sin_descuento, monto_descuento)
            MostrarResumen(costo_sin_descuento, monto_descuento, costo_total, porcentaje_descuento)
        SiNo
            Escribir "Error: El tipo de producto ingresado no es válido."
        FinSi
    SiNo
        Escribir "Error: La cantidad de unidades debe ser un número positivo."
    FinSi
FinAlgoritmo
