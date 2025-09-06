// definir funciones
Funcion base <- obtenerBaseRectangulo
    Definir baseIngresada Como Real
    Escribir "Digite la base del rectángulo en metros:"
    Leer baseIngresada
    base <- baseIngresada   // Retornar base
FinFuncion

Funcion altura <- obtenerAlturaRectangulo
    Definir alturaIngresada Como Real
    Escribir "Digite la altura del rectángulo en metros:"
    Leer alturaIngresada
    altura <- alturaIngresada   // Retornar altura
FinFuncion

Funcion area <- calcularAreaRectangulo(base, altura)
    Definir areaCalculada Como Real
    areaCalculada <- base * altura
    area <- areaCalculada    // Retornar área
FinFuncion

// Algoritmo principal
Algoritmo calcularAreaRectanguloPrincipal
    Definir baseRectangulo, alturaRectangulo, areaRectangulo Como Real
	
    // Captura de datos
    baseRectangulo <- obtenerBaseRectangulo()
    alturaRectangulo <- obtenerAlturaRectangulo()
	
    // Cálculo del área
    areaRectangulo <- calcularAreaRectangulo(baseRectangulo, alturaRectangulo)
	
    // Mostrar resultado
    Escribir "El área del rectángulo es: ", areaRectangulo
FinAlgoritmo