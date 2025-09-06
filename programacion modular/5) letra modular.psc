// Función para leer una letra
Funcion letra <- leerLetra
    Definir letraAux Como Caracter
    Escribir "Asigne una letra: "
    Leer letraAux
    letra <- letraAux    // Retornar la letra
FinFuncion

SubProceso  mostrarLetra(letra)
	Escribir "La letra asignada es: ", letra
FinSubProceso

// Algoritmo principal
Algoritmo La_Letra
    Definir letra Como Caracter
	
    letra <- leerLetra()
    mostrarLetra(letra)
FinAlgoritmo