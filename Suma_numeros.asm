;---------------------------------------------------------
; SUMA DE LOS PRIMEROS N NUMEROS NATURALES
;---------------------------------------------------------

.MODEL SMALL
.STACK 100H

.DATA

msg1 DB "Ingrese un numero del 1 al 9: $"
msg2 DB 13,10,"La suma es: $"

suma DB 0
n DB 0

.CODE

MAIN PROC

    ; Inicializar datos
    MOV AX, @DATA
    MOV DS, AX

    ; Mostrar mensaje
    MOV AH, 09H
    LEA DX, msg1
    INT 21H

    ; Leer numero
    MOV AH, 01H
    INT 21H

    ; Convertir ASCII a numero
    SUB AL, 30H

    ; Guardar numero
    MOV n, AL

    ; Inicializar contador
    MOV BL, 1

    ; suma = 0
    MOV suma, 0

;---------------------------------------------------------
; CICLO
;---------------------------------------------------------

SUMAR:

    MOV AL, suma
    ADD AL, BL
    MOV suma, AL

    INC BL

    CMP BL, n
    JBE SUMAR

;---------------------------------------------------------
; MOSTRAR TEXTO
;---------------------------------------------------------

    MOV AH, 09H
    LEA DX, msg2
    INT 21H

;---------------------------------------------------------
; CONVERTIR RESULTADO
;---------------------------------------------------------

    MOV AL, suma
    MOV AH, 0

    MOV BL, 10
    DIV BL
    ; AL = decenas
    ; AH = unidades

    ; Guardar unidades
    MOV BH, AH

;---------------------------------------------------------
; MOSTRAR DECENAS
;---------------------------------------------------------

    ADD AL, 30H
    MOV DL, AL

    MOV AH, 02H
    INT 21H

;---------------------------------------------------------
; MOSTRAR UNIDADES
;---------------------------------------------------------

    MOV DL, BH
    ADD DL, 30H

    MOV AH, 02H
    INT 21H

;---------------------------------------------------------
; FINALIZAR
;---------------------------------------------------------

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
