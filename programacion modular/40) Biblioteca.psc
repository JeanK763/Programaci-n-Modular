//Definir Funciones
Funcion tituloLocal <- SolicitarTitulo
    Definir tituloAux Como Cadena
    Escribir "Por favor ingrese el título del libro:"
    Leer tituloAux
    tituloLocal <- tituloAux
FinFuncion

Funcion autorLocal <- SolicitarAutor
    Definir autorAux Como Cadena
    Escribir "Por favor ingrese el nombre del autor:"
    Leer autorAux
    autorLocal <- autorAux
FinFuncion

Funcion paginasLocal <- SolicitarNumeroPaginas
    Definir paginasAux Como Entero
    Escribir "Por favor ingrese el número de páginas:"
    Leer paginasAux
    paginasLocal <- paginasAux
FinFuncion

SubProceso MostrarLibros(acumuladorLibros)
    Escribir "LIBROS REGISTRADOS:"
    Escribir acumuladorLibros
FinSubProceso

//algoritmo principal
Algoritmo Biblioteca
    Definir titulo, autor Como Cadena
    Definir N_paginas Como Entero
    Definir acumulador Como Cadena
    Definir opcionUsuario Como Entero
	
    acumulador <- ""
	
    Repetir
        Escribir ""
        Escribir "===== MENÚ PRINCIPAL ====="
        Escribir "1. Registrar libro"
        Escribir "2. Imprimir libros"
        Escribir "3. Salir del programa"
        Escribir "Ingrese la opción (1-3):"
        Leer opcionUsuario
		
        Segun opcionUsuario Hacer
            1:
                titulo <- SolicitarTitulo()
                autor <- SolicitarAutor()
                N_paginas <- SolicitarNumeroPaginas()
				
                acumulador <- acumulador + "Título: " + titulo + ", Autor: " + autor + ", Páginas: " + ConvertirATexto(N_paginas) + " " +"//==//"
            2:
                MostrarLibros(acumulador)
            3:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción no válida. Por favor ingrese una opción válida (1-3)"
        FinSegun
    Hasta Que opcionUsuario = 3
FinAlgoritmo
