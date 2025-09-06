//Definir funciones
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

//validacion de la temperatura
Funcion temperaturaValida <- ValidarTemperatura(temp)
	Definir esValida Como Logico
	Si (temp >= 12) Y (temp <= 38) Entonces
		esValida <- Verdadero
	SiNo
		esValida <- Falso
	FinSi
	temperaturaValida <- esValida
FinFuncion

// validacion del piso
Funcion pisoValido <- ValidarPiso(p)
	Definir esValido Como Logico
	Si (p >= 1) Y (p <= 10) Entonces
		esValido <- Verdadero
	SiNo
		esValido <- Falso
	FinSi
	pisoValido <- esValido
FinFuncion

// Mostrar Resultado
SubProceso MostrarResultado(temperaturaValida, pisoValido, piso)
	Si temperaturaValida Entonces
		Escribir "Temperatura adecuada. Ingrese el piso (1-10):"
		Si pisoValido Entonces
			Escribir "En movimiento..."
			Escribir "Ha llegado al piso: ", piso
		SiNo
			Escribir "ERROR: el número de piso no es válido. (1-10)"
		FinSi
	SiNo
		Escribir "ATENCIÓN: Temperatura fuera del rango (12-38 °C). El ascensor no funcionará."
	FinSi
FinSubProceso

// Algoritmo principal
Algoritmo ascensor_temperatura
	// Mensaje de advertencia inicial
	Escribir "ATENCIÓN, EL ASCENSOR NO CUMPLIRÁ SU FUNCIÓN SI LA TEMPERATURA SUPERA LOS 38 GRADOS C°"
	
	// Leer temperatura
	temperatura <- LeerReal("temperatura en grados C")
	
	// Validar temperatura
	temperaturaValida <- ValidarTemperatura(temperatura)
	
	Si temperaturaValida Entonces
		// Pedir piso y validar
		piso <- LeerEntero("piso (1-10)")
		pisoValido <- ValidarPiso(piso)
		
		// Mostrar resultado con ambas validaciones
		MostrarResultado(temperaturaValida, pisoValido, piso)
	SiNo
		// Mostrar mensaje si la temperatura no es válida
		MostrarResultado(temperaturaValida, Falso, 0)
	FinSi
FinAlgoritmo
