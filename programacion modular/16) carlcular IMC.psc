// definir funciones
Funcion peso <- solicitarPesoPersona(numeroPersona)
    Definir pesoAux Como Real
    Escribir "Digite el peso de la persona ", numeroPersona, " (kg):"
    Leer pesoAux
    peso <- pesoAux    // Retornar el peso ingresado
FinFuncion

Funcion estatura <- solicitarEstaturaPersona(numeroPersona)
    Definir estaturaAux Como Real
    Escribir "Digite la altura de la persona ", numeroPersona, " (m):"
    Leer estaturaAux
    estatura <- estaturaAux   // Retornar la estatura ingresada
FinFuncion

Funcion imc <- calcularIMC(peso, estatura)
    Definir imcAux Como Real
    imcAux <- peso / (estatura * estatura)
    imc <- imcAux   // Retornar el IMC calculado
FinFuncion

// Algoritmo principal 
Algoritmo calcularIMC_
    Definir peso1, estatura1, imc1 Como Real
    Definir peso2, estatura2, imc2 Como Real
	
    peso1 <- solicitarPesoPersona(1)
    estatura1 <- solicitarEstaturaPersona(1)
    imc1 <- calcularIMC(peso1, estatura1)
	
    peso2 <- solicitarPesoPersona(2)
    estatura2 <- solicitarEstaturaPersona(2)
    imc2 <- calcularIMC(peso2, estatura2)
	
    Escribir "El IMC de la primera persona es: ", imc1
    Escribir "El IMC de la segunda persona es: ", imc2
FinAlgoritmo
