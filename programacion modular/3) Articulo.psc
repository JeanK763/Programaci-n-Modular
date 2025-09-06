// definir funciones 
Funcion precio <- obtenerPrecio
    Definir precioAux Como Real
    Escribir "Ingrese el precio del artículo: "
    Leer precioAux
    precio <- precioAux   // Retornar el precio
FinFuncion

Funcion mensaje <- imprimirPrecio(precio)
    Definir imp Como Cadena
    imp <- "El precio del artículo es: $" + ConvertirATexto(precio)
    mensaje <- imp        // Retornar mensaje
FinFuncion

//algoritmo principal
Algoritmo Articulo
    Definir precio Como Real
    Definir mensajeSalida Como Cadena
	
    precio <- obtenerPrecio()
    mensajeSalida <- imprimirPrecio(precio)
	
    // Mostrar resultados
    Escribir mensajeSalida
FinAlgoritmo