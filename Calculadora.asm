;-----------------------------------------------------
; CALCULADORA BASICA EN ENSAMBLADOR (DOS)
; Lee dos numeros y una operacion
; (+,-,*,/) y muestra el resultado
;-----------------------------------------------------

.model small
; Define un modelo de memoria pequeño (code+data en segmentos separados)

.stack 100h
; Reserva 256 bytes para la pila

.data
    ; Sección de datos: aquí van los mensajes y variables

    msg1   db "Ingrese primer numero: $"
    ; Mensaje para pedir el primer número

    msg2   db 0Dh,0Ah,"Ingrese segundo numero: $"
    ; Salto de línea y mensaje para el segundo número

    msg3   db 0Dh,0Ah,"Ingrese operacion (+,-,*,/): $"
    ; Mensaje para pedir el operador

    msgRes db 0Dh,0Ah,"Resultado: $"
    ; Texto para mostrar el resultado

    msgErr db 0Dh,0Ah,"Operacion invalida$"
    ; Mensaje de error si el operador no es válido

    msgDiv db 0Dh,0Ah,"Error division por cero$"
    ; Mensaje de error si se intenta dividir entre cero

    num1   db ?
    ; Variable para guardar el primer número

    num2   db ?
    ; Variable para guardar el segundo número

    op     db ?
    ; Variable para guardar el operador (+,-,*,/)

    res    db ?
    ; Variable para guardar el resultado

.code
    ; Sección de código: instrucciones del programa

main proc
    ; Inicio del procedimiento principal

             mov ax,@data
    ; Cargar dirección del segmento de datos

             mov ds,ax
    ; Inicializar DS con ese segmento

             ;----------------------------
             ; LEER PRIMER NUMERO
             ;----------------------------
             mov ah,09h
    ; Función DOS para imprimir cadena

             lea dx,msg1
    ; Dirección del mensaje

             int 21h
    ; Mostrar mensaje en pantalla

             mov ah,01h
    ; Función DOS para leer un carácter del teclado

             int 21h
    ; Ejecutar la interrupción para capturar la tecla

             sub al,'0'
    ; Convertir el carácter ASCII a número real

             mov num1,al
    ; Guardar el número en la variable num1

             ;----------------------------
             ; LEER OPERADOR
             ;----------------------------
             mov ah,09h
    ; Mostrar mensaje de operador

             lea dx,msg3
    ; Dirección del mensaje

             int 21h
    ; Mostrar mensaje en pantalla

             mov ah,01h
    ; Leer operador (+,-,*,/)

             int 21h
    ; Capturar la tecla del operador

             mov op,al
    ; Guardar operador en variable op

             ;----------------------------
             ; LEER SEGUNDO NUMERO
             ;----------------------------
             mov ah,09h
    ; Mostrar mensaje de segundo número

             lea dx,msg2
    ; Dirección del mensaje

             int 21h
    ; Mostrar mensaje en pantalla

             mov ah,01h
    ; Leer carácter

             int 21h
    ; Capturar la tecla

             sub al,'0'
    ; Convertir ASCII a número

             mov num2,al
    ; Guardar en num2

             ;----------------------------
             ; PREPARAR OPERANDOS
             ;----------------------------
             mov al,num1
    ; AL = primer número

             mov bl,num2
    ; BL = segundo número

             ;----------------------------
             ; COMPARAR OPERACIONES
             ;----------------------------
             cmp op,'+'
    ; ¿Operador es +?

             je  suma
    ; Sí → ir a suma

             cmp op,'-'
    ; ¿Operador es -?

             je  resta

             cmp op,'*'
    ; ¿Operador es *?

             je  mult

             cmp op,'/'
    ; ¿Operador es /?

             je  divi

             jmp errorOp
    ; Si no coincide con ninguno → error

    ;----------------------------
    ; SUMA
    ;----------------------------
    suma:
             add al,bl
    ; AL = AL + BL

             jmp mostrar
    ; Ir a mostrar resultado

    ;----------------------------
    ; RESTA
    ;----------------------------
    resta:
             sub al,bl
    ; AL = AL - BL

             jmp mostrar

    ;----------------------------
    ; MULTIPLICACION
    ;----------------------------
    mult:
             mul bl
    ; AL * BL → resultado en AX

             jmp mostrar

    ;----------------------------
    ; DIVISION
    ;----------------------------
    divi:
             cmp bl,0
    ; ¿BL=0?

             je  errorDiv
    ; Sí → error división por cero

             mov ah,0
    ; Preparar AX (AH=0)

             div bl
    ; AL = AL / BL

             jmp mostrar

    ;----------------------------
    ; MOSTRAR RESULTADO
    ;----------------------------
    mostrar:
             mov res,al
    ; Guardar resultado en variable res

             mov ah,09h
    ; Mostrar mensaje "Resultado:"

             lea dx,msgRes
    ; Dirección del mensaje

             int 21h
    ; Mostrar mensaje en pantalla

             mov al,res
    ; Cargar resultado

             mov ah,0
    ; Limpiar AH para división

             mov bl,10
    ; Divisor = 10 (para separar decenas y unidades)

             div bl
    ; AL = decenas, AH = unidades

             mov bh,ah
    ; Guardar unidades en BH

             cmp al,0
    ; ¿Hay decenas?

             je  unidades
    ; Si no, solo mostrar unidades

             add al,'0'
    ; Convertir decenas a ASCII

             mov dl,al
    ; Cargar decenas en DL

             mov ah,02h
    ; Función DOS para imprimir carácter

             int 21h
    ; Mostrar decenas

    unidades:
             mov dl,bh
    ; Cargar unidades

             add dl,'0'
    ; Convertir a ASCII

             mov ah,02h
    ; Función DOS para imprimir carácter

             int 21h
    ; Mostrar unidades

             jmp salir
    ; Terminar

    ;----------------------------
    ; MENSAJE ERROR OPERADOR
    ;----------------------------
    errorOp:
             mov ah,09h
    ; Función DOS para imprimir cadena

             lea dx,msgErr
    ; Dirección del mensaje

             int 21h
    ; Mostrar mensaje de error

             jmp salir
    ; Terminar

    ;----------------------------
    ; MENSAJE ERROR DIVISION
    ;----------------------------
    errorDiv:
             mov ah,09h
    ; Función DOS para imprimir cadena

             lea dx,msgDiv
    ; Dirección del mensaje

             int 21h
    ; Mostrar mensaje de error

    ;----------------------------
    ; FINALIZAR
    ;----------------------------
    salir:
             mov ah,4Ch
    ; Función DOS para terminar programa

             int 21h
    ; Ejecutar interrupción para salir

main endp
    ; Fin del procedimiento principal

end main
; Fin del programa
