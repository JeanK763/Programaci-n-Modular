// Definir Funciones
Funcion nombreDelDia <- solicitarNombreDia(numeroDia)
    Definir nombreIngresado Como Cadena
    Escribir "Ingrese el nombre del día ", numeroDia, ":"
    Leer nombreIngresado
    nombreDelDia <- nombreIngresado     // Retornar nombre del día
FinFuncion

Funcion ventasDelDia <- solicitarVentasDia(nombreDia)
    Definir ventasIngresadas Como Real
    Escribir "Total de ventas para ", nombreDia, " ($):"
    Leer ventasIngresadas
    ventasDelDia <- ventasIngresadas    // Retornar ventas ingresadas
FinFuncion

Funcion totalVentas <- calcularTotalVentas(venta1, venta2, venta3, venta4, venta5, venta6, venta7)
    Definir totalCalculado Como Real
    totalCalculado <- venta1 + venta2 + venta3 + venta4 + venta5 + venta6 + venta7
    totalVentas <- totalCalculado        // Retornar total ventas semana
FinFuncion

// Algoritmo principal
Algoritmo calcularTotalVentasSemana
    Definir dia1, dia2, dia3, dia4, dia5, dia6, dia7 Como Cadena
    Definir ventas1, ventas2, ventas3, ventas4, ventas5, ventas6, ventas7, totalSemanal Como Real
	
    dia1 <- solicitarNombreDia(1)
    ventas1 <- solicitarVentasDia(dia1)
	
    dia2 <- solicitarNombreDia(2)
    ventas2 <- solicitarVentasDia(dia2)
	
    dia3 <- solicitarNombreDia(3)
    ventas3 <- solicitarVentasDia(dia3)
	
    dia4 <- solicitarNombreDia(4)
    ventas4 <- solicitarVentasDia(dia4)
	
    dia5 <- solicitarNombreDia(5)
    ventas5 <- solicitarVentasDia(dia5)
	
    dia6 <- solicitarNombreDia(6)
    ventas6 <- solicitarVentasDia(dia6)
	
    dia7 <- solicitarNombreDia(7)
    ventas7 <- solicitarVentasDia(dia7)
	
    totalSemanal <- calcularTotalVentas(ventas1, ventas2, ventas3, ventas4, ventas5, ventas6, ventas7)
	
    Escribir "El total de ventas en la semana es: ", totalSemanal
FinAlgoritmo
