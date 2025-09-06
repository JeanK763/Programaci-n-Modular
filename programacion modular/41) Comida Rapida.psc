// Definir Funciones
Funcion seleccion <- MostrarMenu
    Definir seleccion Como Entero
    Escribir "===== MENU DE COMIDAS RAPIDAS ====="
    Escribir "1. Hamburguesa - $12000"
    Escribir "2. Perro Caliente - $8000"
    Escribir "3. Pizza - $6000"
    Escribir "4. Gaseosa - $3000"
    Escribir "5. Papas Fritas - $5000"
    Escribir "0. Terminar pedido"
    Escribir "Elija una opción (0-5):"
    Leer seleccion
FinFuncion

Funcion precio <- ObtenerPrecio(eleccion)
    Definir precio Como Entero
    Segun eleccion Hacer
        1: precio <- 12000
        2: precio <- 8000
        3: precio <- 6000
        4: precio <- 3000
        5: precio <- 5000
        De Otro Modo:
            precio <- 0
    FinSegun
FinFuncion

// Algoritmo principal
Algoritmo Comida_Rapida_XD
    Definir eleccionUsuario Como Entero
    Definir acumulado Como Entero
    acumulado <- 0
	
    Repetir
        eleccionUsuario <- MostrarMenu()
        Si eleccionUsuario <> 0 Entonces
            acumulado <- acumulado + ObtenerPrecio(eleccionUsuario)
        FinSi
    Hasta Que eleccionUsuario = 0
	
    Escribir "=============================="
    Escribir "El costo total de su pedido es: $", acumulado
    Escribir "¡Gracias por su compra! Vuelva pronto."
FinAlgoritmo
