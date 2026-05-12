; Programa: Mostrar cadena personalizada CON ICONOS (ASCII extendido)
; Objetivo: Mostrar nombre y carrera con formato decorativo
; Usa códigos ASCII para garantizar compatibilidad

.model small
.stack 100h

.data
; ASCII extendido:
; 01 = ☺ (carita feliz)
; 02 = ☻ (carita triste)
; 03 = ♥ (corazón)
; 04 = ♦ (diamante)
; 05 = ♣ (trébol)
; 06 = ♠ (espada)
; 07 = • (punto)
; 08 = ◘ (cuadrado invertido)

; Línea superior con caritas felices
linea db 01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,01,'$'

; También podemos crear una línea con formato mixto
linea2 db "═══════════════════════════════════════$"

; Nombre con iconos (☻ + nombre + ☺)
nombre db 0Dh,0Ah,02,'  ', ">>> NOMBRE: Jorge IvAn Sierra Suarez <<<",'  ',01,'$'

; Carrera con iconos (♥ + ♠)
carrera db 0Dh,0Ah,03,'  ', ">>> CARRERA: Ingenieria en Sistemas <<<",'  ',06,'$'

; Línea inferior decorativa con corazones y diamantes
fin db 0Dh,0Ah,03,04,03,04,03,04,03,04,03,04,03,04,03,04,03,04,03,04,03,04,03,04,03,04,'$'

; Banner decorativo
banner db 0Dh,0Ah,'  ╔══════════════════════════════════════╗','$'
banner2 db 0Dh,0Ah,'  ║      BIENVENIDO A MI PROGRAMA        ║','$'
banner3 db 0Dh,0Ah,'  ╚══════════════════════════════════════╝','$'

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Mostrar banner superior (opcional)
    mov ah, 09h
    lea dx, banner
    int 21h

    mov ah, 09h
    lea dx, banner2
    int 21h

    mov ah, 09h
    lea dx, banner3
    int 21h

    ; Línea superior con caritas
    mov ah, 09h
    lea dx, linea
    int 21h

    ; Nombre con iconos
    mov ah, 09h
    lea dx, nombre
    int 21h

    ; Carrera con iconos
    mov ah, 09h
    lea dx, carrera
    int 21h

    ; Línea inferior con corazones/diamantes
    mov ah, 09h
    lea dx, fin
    int 21h

    mov ah, 4Ch
    int 21h
main endp
end main
