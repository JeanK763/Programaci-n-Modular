// TOMA DE DATOS 
Funcion valor_ <- LeerTiempo(mensaje)
    Definir valorAux Como Real
    Escribir "Ingrese el ", mensaje, " tiempo parcial (en horas):"
    Leer valorAux
    valor_ <- valorAux      // Retornar el valor leído con guion bajo para evitar conflicto
FinFuncion

// PROCESAMIENTO
Funcion suma_ <- SumarTresTiempos(a, b, c)
    Definir sumaAux Como Real
    sumaAux <- a + b + c
    suma_ <- sumaAux        // Retornar la suma con guion bajo
FinFuncion

// SALIDA
SubProceso MostrarTotal(total_)
    Escribir "El tiempo total de viaje es: ", total_, " horas"
FinSubProceso

// ALGORITMO PRINCIPAL
Algoritmo CalcularTiempo
    // Declaración de variables
    Definir t1, t2, t3, total_ Como Real
    // Tomar datos (ahora pasamos la etiqueta)
    t1 <- LeerTiempo("primer")
    t2 <- LeerTiempo("segundo")
    t3 <- LeerTiempo("tercer")
    // Procesar
    total_ <- SumarTresTiempos(t1, t2, t3)
    // Mostrar resultados
    MostrarTotal(total_)
FinAlgoritmo
