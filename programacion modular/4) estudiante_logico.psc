// Definir Funciones
Funcion esEstudiante <- leerEsEstudiante
    Definir estudiante Como Logico
    Escribir "¿Es usted estudiante? (verdadero/falso): "
    Leer estudiante
    esEstudiante <- estudiante    // Retornar valor
FinFuncion

Funcion mostrarEstado(estudiante)
    Escribir "¿Es un estudiante?: ", estudiante
FinFuncion

//Algoritmo principal
Algoritmo Es_studiante
    Definir sEstudiante Como Logico
	
    sEstudiante <- leerEsEstudiante()
    mostrarEstado(sEstudiante)
FinAlgoritmo