//Definir funciones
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

Funcion realNumero <- LeerReal(etiqueta)
    Definir realAux Como Real
    Escribir "Por favor, ingrese ", etiqueta, ":"
    Leer realAux
    realNumero <- realAux
FinFuncion

Funcion subtotalProducto <- CalcularSubtotal(cantidad, precioUnitario)
    Definir subtotalAux Como Real
    subtotalAux <- cantidad * precioUnitario
    subtotalProducto <- subtotalAux
FinFuncion

Funcion montoImpuesto <- CalcularImpuesto(subtotal, esEstudiante)
    Definir impuestoAux Como Real
    Si esEstudiante Entonces
        impuestoAux <- subtotal * 0.05
    SiNo
        impuestoAux <- subtotal * 0.13
    FinSi
    montoImpuesto <- impuestoAux
FinFuncion

Funcion totalPagar <- CalcularTotal(subtotal, impuesto)
    Definir totalAux Como Real
    totalAux <- subtotal + impuesto
    totalPagar <- totalAux
FinFuncion

Funcion tipoCliente <- AsignarTipoCliente(cantidad)
    Definir tipoAux Como Caracter
    Si cantidad < 20 Entonces
        tipoAux <- "001" // Minorista
    SiNo
        tipoAux <- "002" // Mayorista
    FinSi
    tipoCliente <- tipoAux
FinFuncion

SubProceso MostrarFactura(nombreCliente, nombreProducto, cantidadProducto, precioUnitario, esEstudiante, tipoCliente, subtotal, impuesto, total)
    Escribir "----------------------"
    Escribir "----- FACTURA -----"
    Escribir "----------------------"
    Escribir "Cliente: ", nombreCliente
    Escribir "Producto: ", nombreProducto
    Escribir "Cantidad: ", cantidadProducto
    Escribir "Precio unitario: $", precioUnitario
    Escribir "Es estudiante: ", esEstudiante
    Escribir "Tipo de cliente (código): ", tipoCliente
    Escribir ""
    Escribir "Subtotal: $", subtotal
    Escribir "Impuesto: $", impuesto
    Escribir "TOTAL A PAGAR: $", total
    Escribir "----------------------"
FinSubProceso

// Algoritmo principal 
Algoritmo GenerarFactura
    Definir nombreCliente Como Caracter
    Definir nombreProducto Como Caracter
    Definir cantidadProducto Como Entero
    Definir precioUnitario Como Real
    Definir esEstudiante Como Logico
    Definir tipoClienteCodigo Como Caracter
    Definir subtotalProducto Como Real
    Definir montoImpuesto como Real
    Definir totalFactura como Real
	
    // Entrada de datos
    nombreCliente <- LeerTexto("nombre del cliente")
    nombreProducto <- LeerTexto("nombre del producto")
    cantidadProducto <- LeerEntero("cantidad de productos")
    precioUnitario <- LeerReal("precio unitario del producto")
	
    Escribir "¿El cliente es estudiante? (1=Sí, 0=No):"
    Definir opcionEstudiante Como Entero
    Leer opcionEstudiante
    esEstudiante <- (opcionEstudiante = 1)
	
    // Calcular subtotal
    subtotalProducto <- CalcularSubtotal(cantidadProducto, precioUnitario)
	
    // Calcular impuesto según estudiante
    montoImpuesto <- CalcularImpuesto(subtotalProducto, esEstudiante)
	
    // Calcular total
    totalFactura <- CalcularTotal(subtotalProducto, montoImpuesto)
	
    // Asignar tipo de cliente segun cantidad
    tipoClienteCodigo <- AsignarTipoCliente(cantidadProducto)
	
    // Mostrar factura
    MostrarFactura(nombreCliente, nombreProducto, cantidadProducto, precioUnitario, esEstudiante, tipoClienteCodigo, subtotalProducto, montoImpuesto, totalFactura)
FinAlgoritmo
