// definir funciones
Funcion temperaturaIngresada <- LeerReal(descripcionTemperatura)
    Definir temperaturaAux Como Real
    Escribir "Por favor ingrese la ", descripcionTemperatura, ":"
    Leer temperaturaAux
    temperaturaIngresada <- temperaturaAux
FinFuncion

Funcion pisoIngresado <- LeerEntero(descripcionPiso)
    Definir pisoAux Como Entero
    Escribir "Ingrese el ", descripcionPiso, ":"
    Leer pisoAux
    pisoIngresado <- pisoAux
FinFuncion

Funcion temperaturaValida <- ValidarTemperatura(temperatura)
    Definir esValida Como Logico
    Si (temperatura >= 12) Y (temperatura <= 38) Entonces
        esValida <- Verdadero
    SiNo
        esValida <- Falso
    FinSi
    temperaturaValida <- esValida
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

SubProceso MostrarResultado(temperatura, esTempValida, esPisoValido, piso)
    Si esTempValida Entonces
        Escribir "Temperatura adecuada (", temperatura, " °C)."
        Si esPisoValido Entonces
            Escribir "En movimiento..."
            Escribir "Ha llegado al piso: ", piso
        SiNo
            Escribir "ERROR: el número de piso no es válido. (de 1 a 10)"
        FinSi
    SiNo
        Si temperatura < 12 Entonces
            Escribir "ATENCIÓN: La temperatura de ", temperatura, " °C está por debajo del mínimo permitido (12 °C)."
        SiNo
            Escribir "ALERTA: La temperatura de ", temperatura, " °C supera el máximo permitido (38 °C)."
        FinSi
        Escribir "El ascensor no funcionará."
    FinSi
FinSubProceso

// --- Algoritmo principal ---
Algoritmo Ascensor_Temperatura
    // Advertencia inicial para el usuario
    Escribir "ATENCION, EL ASCENSOR NO CUMPLIRA SU FUNCION SI LA TEMPERATURA SUPERA LOS 38 GRADOS CELSIUS."
	
    //leer temperatura
    temperatura <- LeerReal("temperatura actual en °C")
	
    // Validar temperatura
    esTempValida <- ValidarTemperatura(temperatura)
	
    Si esTempValida Entonces
        piso <- LeerEntero("piso (1-10)")
        esPisoValido <- ValidarPiso(piso)
		
        // Mostrar resultados 
        MostrarResultado(temperatura, esTempValida, esPisoValido, piso)
    SiNo
        // Mostrar mensaje de temperatura no válida
        MostrarResultado(temperatura, esTempValida, Falso, 0)
    FinSi
FinAlgoritmo
