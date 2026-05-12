;------------------------------------------------------------------------------
; Programa: Contador ascendente (CORREGIDO)
; Objetivo: Mostrar números del 1 al 10 secuencialmente.
; Concepto: Uso de bucle LOOP y conversión de números a ASCII.
;------------------------------------------------------------------------------

.model small
; Define un modelo de memoria pequeño
.stack 100h
; Reserva 100h bytes para la pila

.data
; Sección de datos (mensajes y variables)
msg db "Contador del 1 al 10:",0Dh,0Ah,"$"
; Mensaje inicial con salto de línea

.code
; Sección de código (instrucciones del programa)
main proc
; Inicio del procedimiento principal

    mov ax, @data
    ; Cargar dirección del segmento de datos
    mov ds, ax
    ; Inicializar el registro DS con ese segmento

    mov ah, 09h
    ; Función DOS para imprimir cadenas
    lea dx, msg
    ; Cargar dirección del mensaje en DX
    int 21h
    ; Llamar a la interrupción para mostrar el mensaje

    mov cx, 10
    ; CX = 10 → número de repeticiones (del 1 al 10)
    mov bl, 1
    ; *** CORRECCIÓN: Usar BL en lugar de AL ***
    ; BL = 1 → primer número a mostrar
    ; BL no es afectado por la función 02h de DOS

;----------------------------
; Bucle principal
;----------------------------
loop1:                      ; Etiqueta de inicio del bucle
    cmp bl, 10              ; Compara BL con 10 (¿es el número 10?)
    je mostrar_diez         ; Si es igual a 10, salta a mostrar_diez

    mov dl, bl              ; Copia el número (1-9) de BL a DL
    add dl, '0'             ; Suma 48 para convertirlo a carácter ASCII
    mov ah, 02h             ; Función 02h de DOS: mostrar un carácter
    int 21h                 ; Llama a DOS para imprimir el carácter
    jmp siguiente           ; Salta a siguiente (evita ejecutar mostrar_diez)

mostrar_diez:
; Etiqueta para mostrar el número 10
    mov dl, '1'
    ; Carga el carácter '1' en DL
    mov ah, 02h
    ; Función 02h de DOS: mostrar un carácter
    int 21h
    ; Imprime el '1'
    mov dl, '0'
    ; Carga el carácter '0' en DL
    int 21h
    ; Imprime el '0' (junto al '1' forma "10")

siguiente:
; Etiqueta para continuar después de mostrar
    inc bl
    ; *** CORRECCIÓN: Incrementa BL (no AL) ***
    ; BL pasa al siguiente número: 2, 3, 4...
    loop loop1
    ; Decrementa CX y repite el bucle si CX > 0

;----------------------------
; Finalizar programa
;----------------------------
    mov ah, 4Ch
    ; Función DOS para terminar el programa
    int 21h

main endp
; Fin del procedimiento principal
end main
; Fin del programa
