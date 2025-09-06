Funcion edad <- ObtenerEdad
    Definir edadAux Como Entero
    Escribir "Por favor ingrese su edad: "
    Leer edadAux
    edad <- edadAux
FinFuncion

Funcion categoria <- ClasificarEdad(edadParam)
    Definir categoriaAux Como Entero
    Si edadParam <= 7 Entonces
        categoriaAux <- 1
    Sino Si edadParam < 18 Entonces
			categoriaAux <- 2
		Sino Si edadParam <= 30 Entonces
				categoriaAux <- 3
			Sino
				categoriaAux <- 4
			FinSi
		FinSi
	FinSi
	categoria <- categoriaAux
FinFuncion

SubProceso MostrarRecomendacion(categoriaParam)
    Segun categoriaParam Hacer
        1: Escribir "Se recomiendan películas animadas y educativas aptas para todas las edades."
        2: Escribir "Se recomiendan películas adecuadas para la familia, animaciones, aventuras y comedias familiares."
        3: Escribir "Se ofrece una variedad de géneros, como acción, drama, comedia y ciencia ficción."
        4: Escribir "Se recomiendan películas clásicas y dramas que pueden ser de su interés."
    FinSegun
FinSubProceso

Algoritmo Recomendar_Pelicula
    Definir edad, categoria Como Entero
	
    edad <- ObtenerEdad()
    categoria <- ClasificarEdad(edad)
    MostrarRecomendacion(categoria)
FinAlgoritmo
