// Función para solicitar unidades vendidas de un producto
Funcion unidadesVendidas <- solicitarUnidadesVendidas(numeroProducto)
    Definir unidadesAux Como Entero
    Escribir "Ingrese las unidades vendidas del producto ", numeroProducto, ":"
    Leer unidadesAux
    unidadesVendidas <- unidadesAux   // Retornar unidades ingresadas
FinFuncion

// Función para solicitar precio unitario de un producto
Funcion precioUnitario <- solicitarPrecioUnitario(numeroProducto)
    Definir precioAux Como Real
    Escribir "Ingrese el precio unitario del producto ", numeroProducto, ":"
    Leer precioAux
    precioUnitario <- precioAux       // Retornar precio ingresado
FinFuncion

// Función para calcular total unidades vendidas
Funcion totalUnidades <- calcularTotalUnidades(u1, u2, u3)
    Definir totalAux Como Entero
    totalAux <- u1 + u2 + u3
    totalUnidades <- totalAux         // Retornar total unidades
FinFuncion

// Función para calcular total a pagar por los productos
Funcion totalAPagar <- calcularTotalAPagar(u1, p1, u2, p2, u3, p3)
    Definir totalAux Como Real
    totalAux <- u1 * p1 + u2 * p2 + u3 * p3
    totalAPagar <- totalAux           // Retornar total a pagar
FinFuncion

// Algoritmo principal para calcular ventas y total a pagar
Algoritmo Ventas_Productos
    Definir unidades1, unidades2, unidades3 Como Entero
    Definir precio1, precio2, precio3 Como Real
    Definir totalUnidadesVendidas Como Entero
    Definir totalAPagar Como Real
	
    unidades1 <- solicitarUnidadesVendidas(1)
    precio1 <- solicitarPrecioUnitario(1)
	
    unidades2 <- solicitarUnidadesVendidas(2)
    precio2 <- solicitarPrecioUnitario(2)
	
    unidades3 <- solicitarUnidadesVendidas(3)
    precio3 <- solicitarPrecioUnitario(3)
	
    totalUnidadesVendidas <- calcularTotalUnidades(unidades1, unidades2, unidades3)
    totalAPagar <- calcularTotalAPagar(unidades1, precio1, unidades2, precio2, unidades3, precio3)
	
    Escribir "Total de unidades vendidas: ", totalUnidadesVendidas
    Escribir "Total a pagar: $", totalAPagar
FinAlgoritmo
