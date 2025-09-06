//Definir Funcion y SubProcesos
Funcion numOficinas <- PedirCantidadOficinas(tipoPiso)
    Definir cantidadLocal Como Entero
    Segun tipoPiso Hacer
        1: Escribir "Ingrese la cantidad de oficinas del piso Ejecutivo:"
        2: Escribir "Ingrese la cantidad de oficinas del piso VIP:"
        3: Escribir "Ingrese la cantidad de oficinas del piso Normal:"
        4: Escribir "Ingrese la cantidad de oficinas del piso Bodegas:"
    FinSegun
    Leer cantidadLocal
    numOficinas <- cantidadLocal
FinFuncion

Funcion consumoOficina <- PedirConsumoLuz(tipoPiso, numOficina)
    Definir consumoLocal Como Real
    Segun tipoPiso Hacer
        1: Escribir "Ingrese consumo de luz (horas) de oficina ", numOficina, " en piso Ejecutivo:"
        2: Escribir "Ingrese consumo de luz (horas) de oficina ", numOficina, " en piso VIP:"
        3: Escribir "Ingrese consumo de luz (horas) de oficina ", numOficina, " en piso Normal:"
        4: Escribir "Ingrese consumo de luz (horas) de oficina ", numOficina, " en piso Bodegas:"
    FinSegun
    Leer consumoLocal
    consumoOficina <- consumoLocal
FinFuncion

	Funcion mensajeAlarma <- EvaluarConsumo(consumoPiso)
		Definir mensajeLocal Como Cadena
		Si consumoPiso >= 0 Y consumoPiso < 30 Entonces
			mensajeLocal <- "Consumo bajo"
		SiNo
			Si consumoPiso >= 30 Y consumoPiso < 60 Entonces
				mensajeLocal <- "Consumo normal"
			SiNo
				Si consumoPiso >= 60 Y consumoPiso <= 100 Entonces
					mensajeLocal <- "Alto consumo"
				SiNo
					mensajeLocal <- "ALERTA: Consumo excesivo, no se puede seguir utilizando"
				FinSi
			FinSi
		FinSi
		mensajeAlarma <- mensajeLocal
	FinFuncion

SubProceso MostrarConsumoYPiso(tipoPiso, consumoPiso, mensajeAlarma)
    Definir nombrePiso Como Cadena
    Segun tipoPiso Hacer
        1: nombrePiso <- "Ejecutivo"
        2: nombrePiso <- "VIP"
        3: nombrePiso <- "Normal"
        4: nombrePiso <- "Bodegas"
    FinSegun
    Escribir "Consumo total del piso ", nombrePiso, ": ", consumoPiso, " horas"
    Escribir mensajeAlarma
FinSubProceso
//Algoritmo principal
Algoritmo ConsumoLuz
    Definir tipoPiso, i, j, numOficinas Como Entero
    Definir consumoOficina, consumoPiso, consumoPorPiso, consumoTotalEdificio Como Real
    Definir mensajeAlarma Como Cadena
	
    consumoTotalEdificio <- 0
	
    Para i <- 1 Hasta 4 Con Paso 1 Hacer
        tipoPiso <- i
        numOficinas <- PedirCantidadOficinas(tipoPiso)
        consumoPorPiso <- 0
		
        Para j <- 1 Hasta numOficinas Con Paso 1 Hacer
            consumoOficina <- PedirConsumoLuz(tipoPiso, j)
            consumoPorPiso <- consumoPorPiso + consumoOficina
        FinPara
		
        consumoTotalEdificio <- consumoTotalEdificio + consumoPorPiso
        mensajeAlarma <- EvaluarConsumo(consumoPorPiso)
        MostrarConsumoYPiso(tipoPiso, consumoPorPiso, mensajeAlarma)
    FinPara
	
    Escribir "-------------------------------------"
    Escribir "Consumo total del edificio: ", consumoTotalEdificio, " horas"
FinAlgoritmo
