Funcion peso <- ObtenerPeso
    Definir pesoAux Como Real
    Escribir "Digite su peso corporal (kg):"
    Leer pesoAux
    peso <- pesoAux
FinFuncion

Funcion altura <- ObtenerAltura
    Definir alturaAux Como Real
    Escribir "Digite su altura (m):"
    Leer alturaAux
    altura <- alturaAux
FinFuncion

Funcion imc <- CalcularIMC(pesoParam, alturaParam)
    Definir imcAux Como Real
    imcAux <- pesoParam / (alturaParam * alturaParam)
    imc <- imcAux
FinFuncion

Funcion categoria <- ClasificarIMC(imcParam)
    Definir categoriaAux Como Entero
    Si imcParam < 18.5 Entonces
        categoriaAux <- 1
    Sino Si imcParam < 25 Entonces
			categoriaAux <- 2
		Sino Si imcParam < 30 Entonces
				categoriaAux <- 3
			Sino
				categoriaAux <- 4
			FinSi
		FinSi
	FinSi
			categoria <- categoriaAux
FinFuncion

SubProceso MostrarResultado(imcParam, categoriaParam)
    Escribir "Su IMC es: ", imcParam
    Segun categoriaParam Hacer
        1: Escribir "Peso bajo"
        2: Escribir "Peso normal"
        3: Escribir "Sobrepeso"
        4: Escribir "Obesidad"
    FinSegun
FinSubProceso

Algoritmo Asistente
    Definir peso, altura, imc Como Real
    Definir categoria Como Entero
	
    peso <- ObtenerPeso()
    altura <- ObtenerAltura()
    imc <- CalcularIMC(peso, altura)
    categoria <- ClasificarIMC(imc)
    MostrarResultado(imc, categoria)
FinAlgoritmo
