Funcion nombreCliente <- PedirNombre
    Definir nombreLocal Como Cadena
    Escribir "Ingrese su nombre:"
    Leer nombreLocal
    nombreCliente <- nombreLocal
FinFuncion

Funcion hora <- PedirHora
    Definir horaLocal Como Entero
    Repetir
        Escribir "Ingrese la hora actual (1 a 23):"
        Leer horaLocal
        Si horaLocal < 1 O horaLocal > 23 Entonces
            Escribir "Error: la hora debe estar entre 1 y 23."
        FinSi
    Hasta Que horaLocal >= 1 Y horaLocal <= 23
    hora <- horaLocal
FinFuncion

Funcion saludo <- ProcesarSaludo(hora)
    Definir saludoLocal Como Cadena
    Si hora >= 1 Y hora < 12 Entonces
        saludoLocal <- "Buenos días"
    Sino
        saludoLocal <- "Buenas tardes"
    FinSi
    saludo <- saludoLocal
FinFuncion

subProceso MostrarSaludo(nombreCliente, saludo)
    Escribir saludo + ", " + nombreCliente + "!"
FinsubProceso

Algoritmo SaludoCliente
    Definir nombreCliente Como Cadena
    Definir hora Como Entero
    Definir saludo_Cliente Como Cadena
	
    nombreCliente <- PedirNombre()
    hora<- PedirHora()
    saludo_Cliente <- ProcesarSaludo(hora)
    MostrarSaludo(nombreCliente, saludo_Cliente)
FinAlgoritmo
