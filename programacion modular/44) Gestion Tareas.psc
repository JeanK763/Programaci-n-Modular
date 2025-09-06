//Definir Funciones y SubProcesos
Funcion descripcion <- SolicitarDescripcionTarea
    Definir descripcionLocal Como Cadena
    Escribir "Ingrese la descripción de la tarea:"
    Leer descripcionLocal
    descripcion <- descripcionLocal
FinFuncion

Funcion fecha <- SolicitarFechaVencimiento
    Definir fechaLocal Como Cadena
    Escribir "Ingrese la fecha de vencimiento (DD/MM/AAAA):"
    Leer fechaLocal
    fecha <- fechaLocal
FinFuncion

Funcion valido <- CamposValidos(descripcion, fecha)
    Si descripcion <> "" Y fecha <> "" Entonces
        valido <- Verdadero
    SiNo
        valido <- Falso
    FinSi
FinFuncion

SubProceso MostrarErrorCampos
    Escribir "Error: Ambos campos deben estar completos. Intente de nuevo."
FinSubProceso

Funcion respuesta <- PreguntarContinuar
    Definir respuestaLocal Como Caracter
    Escribir "¿Desea ingresar otra tarea? (S/N):"
    Leer respuestaLocal
    respuestaLocal <- Mayusculas(respuestaLocal)
    Mientras respuestaLocal <> "S" Y respuestaLocal <> "N" Hacer
        Escribir "Respuesta inválida. Por favor escriba S o N."
        Leer respuestaLocal
        respuestaLocal <- Mayusculas(respuestaLocal)
    FinMientras
    respuesta <- respuestaLocal
FinFuncion

SubProceso MostrarListadoTareas(listadoTareas)
    Escribir "Listado de tareas ingresadas:"
    Escribir listadoTareas
FinSubProceso
//Algoritmo principal
Algoritmo Gestion_Tareas_XD
    Definir descripcionTarea, fechaVencimientoTarea, textoTareas Como Cadena
    Definir continuarProceso Como Caracter
	
    textoTareas <- ""
    continuarProceso <- "S"
	
    Repetir
        descripcionTarea <- SolicitarDescripcionTarea()
        fechaVencimientoTarea <- SolicitarFechaVencimiento()
		
        Si CamposValidos(descripcionTarea, fechaVencimientoTarea) = Falso Entonces
            MostrarErrorCampos()
        SiNo
            textoTareas <- textoTareas + "Descripción: " + descripcionTarea + " (Vencimiento: " + fechaVencimientoTarea + ") //====//====//"
            continuarProceso <- PreguntarContinuar()
        FinSi
    Hasta Que continuarProceso = "N"
	
    MostrarListadoTareas(textoTareas)
FinAlgoritmo
