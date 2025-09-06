//definir funciones
Funcion temperaturaCelsius <- obtenerTemperaturaCelsius
    Definir tempCelsiusIngresada Como Real
    Escribir "Digite la temperatura en grados Celsius:"
    Leer tempCelsiusIngresada
    temperaturaCelsius <- tempCelsiusIngresada   // Retornar temperatura en Celsius
FinFuncion

Funcion temperaturaFahrenheit <- convertirACelsiusAFahrenheit(temperaturaCelsius)
    Definir tempFahrenheitCalculada Como Real
    tempFahrenheitCalculada <- (temperaturaCelsius * 9 / 5) + 32
    temperaturaFahrenheit <- tempFahrenheitCalculada   // Retornar temperatura en Fahrenheit
FinFuncion

// Algoritmo principal
Algoritmo Celsius_A_Fahrenheit
    Definir temperaturaCelsius, temperaturaFahrenheit Como Real
	
    // Captura de datos
    temperaturaCelsius <- obtenerTemperaturaCelsius()
	
    // Cálculo de la temperatura en Fahrenheit
    temperaturaFahrenheit <- convertirACelsiusAFahrenheit(temperaturaCelsius)
	
    // Mostrar resultados
    Escribir "La temperatura en Fahrenheit es: ", temperaturaFahrenheit
FinAlgoritmo
