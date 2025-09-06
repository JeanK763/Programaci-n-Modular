//Definir Funciones
Funcion pisoIngresado <- LeerEntero(descripcionPiso)
    Definir pisoAux Como Entero
    Escribir "Ingrese el ", descripcionPiso, ":"
    Leer pisoAux
    pisoIngresado <- pisoAux
FinFuncion

Funcion pisoValido <- ValidarPiso(piso)
    Definir esValido Como Logico
    Si (piso >= 1) Y (piso <= 10) Entonces
        esValido <- Verdadero
    SiNo
        esValido <- Falso
    FinSi
    pisoValido <- esValido
FinFuncion

SubProceso MostrarResultado(piso, esValido)
    Si esValido Entonces
        Escribir "Ha llegado al piso ", piso
    SiNo
        Escribir "Error: ingrese un número válido (1-10)"
    FinSi
FinSubProceso

Algoritmo ascensor
    // Solicitar piso de destino
    pisoDestino <- LeerEntero("número de piso (1 a 10)")
	
    // Validar piso ingresado
    esPisoValido <- ValidarPiso(pisoDestino)
	
    // Mostrar resultado según validación
    MostrarResultado(pisoDestino, esPisoValido)
FinAlgoritmo


