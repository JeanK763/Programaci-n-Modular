//definir funciones
Funcion pesoIngresado <- LeerReal(descripcionPeso)
    Definir pesoAux Como Real
    Escribir "Ingrese ", descripcionPeso, ":"
    Leer pesoAux
    pesoIngresado <- pesoAux
FinFuncion

Funcion numeroPiso <- LeerEntero(descripcionPiso)
    Definir pisoAux Como Entero
    Escribir "Ingrese ", descripcionPiso, ":"
    Leer pisoAux
    numeroPiso <- pisoAux
FinFuncion

Funcion esPesoValido <- ValidarPeso(peso)
    Definir pesoValido Como Logico
    Si (peso >= 1) Y (peso <= 250) Entonces
        pesoValido <- Verdadero
    SiNo
        pesoValido <- Falso
    FinSi
    esPesoValido <- pesoValido
FinFuncion

Funcion esPisoValido <- ValidarPiso(piso)
    Definir pisoValido Como Logico
    Si (piso >= 1) Y (piso <= 10) Entonces
        pisoValido <- Verdadero
    SiNo
        pisoValido <- Falso
    FinSi
    esPisoValido <- pisoValido
FinFuncion

SubProceso MostrarResultado(pesoValido, pisoValido, piso)
    Si pesoValido Entonces
        Escribir "Peso válido. Puede ingresar al ascensor."
        Si pisoValido Entonces
            Escribir "En movimiento..."
            Escribir "Ha llegado al piso ", piso
        SiNo
            Escribir "Error: el número de piso no es válido. Ingrese un número entre 1 y 10."
        FinSi
    SiNo
        Escribir "Peso no válido."
        Escribir "El ascensor está en sobrecarga; por favor use las escaleras."
    FinSi
FinSubProceso

Algoritmo ascensor_peso
    Definir pesoUsuario Como Real
    Definir pesoValido Como Logico
    Definir pisoUsuario Como Entero
    Definir pisoValido Como Logico
	
    // Leer peso
    pesoUsuario <- LeerReal("peso en kg (1-250)")
	
    // Validar peso
    pesoValido <- ValidarPeso(pesoUsuario)
	
    Si pesoValido Entonces
        // Leer piso al que desea ir
        pisoUsuario <- LeerEntero("número de piso (1-10)")
        // Validar piso
        pisoValido <- ValidarPiso(pisoUsuario)
        // Mostrar resultados
        MostrarResultado(pesoValido, pisoValido, pisoUsuario)
    SiNo
        MostrarResultado(pesoValido, Falso, 0)
    FinSi
FinAlgoritmo
