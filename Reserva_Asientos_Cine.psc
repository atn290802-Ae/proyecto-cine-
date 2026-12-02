
Funcion precio <- ObtenerPrecio(fila)
    Definir precio Como Real
	
    Si fila >= 1 Y fila <= 3 Entonces
        precio <- 250
    Sino
        Si fila >= 4 Y fila <= 6 Entonces
            precio <- 350
        Sino
            precio <- 500
        FinSi
    FinSi
FinFuncion


Algoritmo Reserva_Asientos_Cine
	
    // PROYECTO 10: RESERVA DE ASIENTOS DE UN CINE
    // Autor: Antonio Santana
	// Colaborador: Mia Yorleni Batista castillo
	
    Definir fila, asiento, opcion Como Entero
    Definir i, j, k Como Entero
    Definir vendidos Como Entero
    Definir cantidad Como Entero
    Definir filaCompra, asientoCompra Como Entero
    Definir filaTemporal, asientoTemporal Como Entero
	
    Definir precio, subtotal Como Real
    Definir descuento, totalPagar Como Real
    Definir totalRecaudado, porcentaje Como Real
	
    Definir compraValida, repetido Como Logico
    Definir asientos, asientosCompra Como Logico
    Definir precios Como Real
	
    Dimension asientos[8,10]
    Dimension precios[8,10]
    Dimension filaCompra[80]
    Dimension asientoCompra[80]
	
    // INICIALIZAR SALA
	
    Para i <- 1 Hasta 8 Hacer
        Para j <- 1 Hasta 10 Hacer
            asientos[i,j] <- Falso
            precios[i,j] <- 0
        FinPara
    FinPara
	
    vendidos <- 0
    totalRecaudado <- 0
	
    Repetir
		
        Escribir ""
        Escribir "  "
        Escribir "       SISTEMA DE RESERVA DE CINE"
        Escribir "  "
        Escribir "1. Ver mapa de asientos"
        Escribir "2. Comprar asientos"
        Escribir "3. Cancelar reserva"
        Escribir "4. Resumen de ventas"
        Escribir "5. Salir"
        Escribir "  "
        Escribir "Seleccione una opcion:"
        Leer opcion
		
        Segun opcion Hacer
			
				// OPCION 1: MOSTRAR MAPA
			
            1:
                Escribir ""
                Escribir " MAPA DEL CINE "
                Escribir "L = LIBRE | X = OCUPADO"
                Escribir ""
				
                Escribir Sin Saltar "     "
				
                Para j <- 1 Hasta 10 Hacer
                    Escribir Sin Saltar j, " "
                FinPara
				
                Escribir ""
				
                Para i <- 1 Hasta 8 Hacer
					
                    Segun i Hacer
                        1: Escribir Sin Saltar "A    "
                        2: Escribir Sin Saltar "B    "
                        3: Escribir Sin Saltar "C    "
                        4: Escribir Sin Saltar "D    "
                        5: Escribir Sin Saltar "E    "
                        6: Escribir Sin Saltar "F    "
                        7: Escribir Sin Saltar "G    "
                        8: Escribir Sin Saltar "H    "
                    FinSegun
					
                    Para j <- 1 Hasta 10 Hacer
						
                        Si asientos[i,j] = Verdadero Entonces
                            Escribir Sin Saltar "X "
                        Sino
                            Escribir Sin Saltar "L "
                        FinSi
						
                    FinPara
					
                    Escribir ""
					
                FinPara
				
				// OPCION 2: COMPRAR VARIOS ASIENTOS
				
            2:
                Escribir ""
                Escribir " COMPRA DE ASIENTOS "
				
                Repetir
                    Escribir "Cuantos asientos desea comprar?"
                    Leer cantidad
					
                    Si cantidad < 1 O cantidad > 80 Entonces
                        Escribir "Cantidad no valida. Intente nuevamente."
                    FinSi
					
                Hasta Que cantidad >= 1 Y cantidad <= 80
				
                subtotal <- 0
                compraValida <- Verdadero
				
                // SELECCIONAR LOS ASIENTOS
				
                Para i <- 1 Hasta cantidad Hacer
					
                    Escribir ""
                    Escribir "Asiento numero ", i
					
                    Escribir "Ingrese la fila (1-8):"
                    Leer filaTemporal
					
                    Escribir "Ingrese el numero de asiento (1-10):"
                    Leer asientoTemporal
					
                    repetido <- Falso
					
                    Si filaTemporal >= 1 Y filaTemporal <= 8 Y asientoTemporal >= 1 Y asientoTemporal <= 10 Entonces
						
                        // COMPROBAR ASIENTOS REPETIDOS
						
                        Si i > 1 Entonces
							
                            Para k <- 1 Hasta i - 1 Hacer
								
                                Si filaCompra[k] = filaTemporal Y asientoCompra[k] = asientoTemporal Entonces
                                    repetido <- Verdadero
                                FinSi
								
                            FinPara
							
                        FinSi
						
                        Si repetido = Verdadero Entonces
							
                            Escribir "ERROR: Asiento seleccionado anteriormente."
                            compraValida <- Falso
                            filaCompra[i] <- 0
                            asientoCompra[i] <- 0
							
                        Sino
							
                            Si asientos[filaTemporal,asientoTemporal] = Verdadero Entonces
								
                                Escribir "ERROR: El asiento ya esta ocupado."
                                compraValida <- Falso
                                filaCompra[i] <- 0
                                asientoCompra[i] <- 0
								
                            Sino
								
                                filaCompra[i] <- filaTemporal
                                asientoCompra[i] <- asientoTemporal
								
                                precio <- ObtenerPrecio(filaTemporal)
                                subtotal <- subtotal + precio
								
                            FinSi
							
                        FinSi
						
                    Sino
						
                        Escribir "ERROR: Fila o asiento inexistente."
                        compraValida <- Falso
						
                        filaCompra[i] <- 0
                        asientoCompra[i] <- 0
						
                    FinSi
					
                FinPara
				
                // CONFIRMAR COMPRA
				
                Si compraValida = Verdadero Entonces
					
                    // APLICAR DESCUENTO DEL 10%
					
                    descuento <- 0
					
                    Si cantidad >= 4 Entonces
                        descuento <- subtotal * 0.10
                    FinSi
					
                    totalPagar <- subtotal - descuento
					
                    // REGISTRAR ASIENTOS
					
                    Para i <- 1 Hasta cantidad Hacer
						
                        fila <- filaCompra[i]
                        asiento <- asientoCompra[i]
						
                        asientos[fila,asiento] <- Verdadero
						
                        precio <- ObtenerPrecio(fila)
                        precios[fila,asiento] <- precio
						
                    FinPara
					
                    vendidos <- vendidos + cantidad
                    totalRecaudado <- totalRecaudado + totalPagar
					
                    // GENERAR FACTURA
					
                    Escribir ""
                    Escribir "  "
                    Escribir "          FACTURA DEL CINE"
                    Escribir "  "
					
                    Para i <- 1 Hasta cantidad Hacer
						
                        Escribir "Fila: ", filaCompra[i]
                        Escribir "Asiento: ", asientoCompra[i]
                        Escribir "Precio: RD$", ObtenerPrecio(filaCompra[i])
                        Escribir "  "
						
                    FinPara
					
                    Escribir "Cantidad de asientos: ", cantidad
                    Escribir "Subtotal: RD$", subtotal
                    Escribir "Descuento: RD$", descuento
                    Escribir "TOTAL A PAGAR: RD$", totalPagar
					
                    Si cantidad >= 4 Entonces
                        Escribir "Descuento aplicado: 10%"
                    Sino
                        Escribir "No aplica descuento."
                    FinSi
					
                    Escribir "  "
                    Escribir "Compra realizada correctamente."
					
                Sino
					
                    Escribir ""
                    Escribir "  "
                    Escribir "COMPRA CANCELADA"
                    Escribir "Uno o mas asientos no son validos."
                    Escribir "No se registro ningun asiento."
                    Escribir "  "
					
                FinSi
				
				// OPCION 3: CANCELAR RESERVA
				
            3:
                Escribir ""
                Escribir " CANCELAR RESERVA "
				
                Escribir "Ingrese la fila (1-8):"
                Leer fila
				
                Escribir "Ingrese el asiento (1-10):"
                Leer asiento
				
                Si fila >= 1 Y fila <= 8 Y asiento >= 1 Y asiento <= 10 Entonces
					
                    Si asientos[fila,asiento] = Verdadero Entonces
						
                        totalRecaudado <- totalRecaudado - precios[fila,asiento]
						
                        precios[fila,asiento] <- 0
                        asientos[fila,asiento] <- Falso
						
                        vendidos <- vendidos - 1
						
                        Escribir "Reserva cancelada correctamente."
						
                    Sino
						
                        Escribir "El asiento no esta reservado."
						
                    FinSi
					
                Sino
					
                    Escribir "Fila o asiento no valido."
					
                FinSi
				
				// OPCION 4: RESUMEN DE VENTAS
				
            4:
                Escribir ""
                Escribir " RESUMEN DE VENTAS "
				
                Escribir "Asientos vendidos: ", vendidos
                Escribir "Asientos disponibles: ", 80 - vendidos
				
                Escribir "Total recaudado: RD$", totalRecaudado
				
                porcentaje <- (vendidos / 80) * 100
				
                Escribir "Ocupacion de la sala: ", porcentaje, "%"
				
                Escribir ""
                Escribir " PRECIOS POR ZONA  "
				
                Escribir "GENERAL (A-C): RD$250"
                Escribir "PREFERENCIAL (D-F): RD$350"
                Escribir "VIP (G-H): RD$500"
				
				// OPCION 5: SALIR
				
            5:
                Escribir ""
                Escribir " "
                Escribir "      GRACIAS POR SU VISITA"
                Escribir " "
                Escribir "Total de asientos vendidos: ", vendidos
                Escribir "Recaudacion final: RD$", totalRecaudado
                Escribir "Hasta pronto."
				
            De Otro Modo:
				
                Escribir "Opcion incorrecta. Intente nuevamente."
				
        FinSegun
		
    Hasta Que opcion = 5
	
FinAlgoritmo
