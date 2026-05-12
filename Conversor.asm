;------------------------------------------------------------------------------
; Programa: Conversor decimal a binario
; Objetivo: Convertir un número (0–9) a binario mostrando bits de MSB a LSB
; Concepto: Uso de TEST y máscaras de bits
;------------------------------------------------------------------------------
; Comentarios iniciales del programa: qué hace, cómo funciona y versión

.model small
; Modelo de memoria SMALL: código y datos usan menos de 64KB cada uno
; Es el modelo más común para programas pequeños en DOS

.stack 100h
; Reserva 256 bytes (100h en hexadecimal) para la pila del programa
; La pila guarda direcciones de retorno y variables temporales

.data
; INICIO DE LA SECCIÓN DE DATOS
; Aquí se definen todas las variables y mensajes del programa

msg db "Ingrese un numero (0-9): $"
; db = Define Byte (define bytes en memoria)
; Crea una cadena de texto: "Ingrese un numero (0-9): "
; El signo $ es un terminador especial que usa DOS para saber dónde acaba el texto
; La variable se llama "msg"

msgRes db 0Dh,0Ah,"Binario: $"
; Define otro mensaje para el resultado
; 0Dh = Carriage Return (CR) - lleva el cursor al inicio de la línea
; 0Ah = Line Feed (LF) - baja el cursor una línea (combinación = nueva línea)
; Luego el texto "Binario: " y el terminador $

.code
; INICIO DE LA SECCIÓN DE CÓDIGO
; Aquí van todas las instrucciones que ejecutará el procesador

main proc
; Declara el inicio del procedimiento principal llamado "main"
; "proc" significa procedure (procedimiento)

    mov ax, @data
    ; mov = mover datos
    ; @data es una etiqueta especial del ensamblador que representa la dirección
    ; del segmento de datos (.data)
    ; Carga esa dirección en el registro AX

    mov ds, ax
    ; Mueve el valor de AX al registro DS (Data Segment)
    ; DS debe apuntar al segmento donde están nuestras variables (msg, msgRes)
    ; Sin esto, el programa no podría acceder a los mensajes

    ; Mostrar mensaje de solicitud
    ; Comentario que explica el bloque siguiente

    mov ah, 09h
    ; Prepara el registro AH con el valor 09h (hexadecimal)
    ; 09h es el número de función de DOS para "mostrar cadena de texto"
    ; AH (high byte of AX) indica qué servicio de DOS queremos usar

    lea dx, msg
    ; LEA = Load Effective Address (cargar dirección efectiva)
    ; Calcula la dirección de la variable "msg" y la guarda en DX
    ; DX debe apuntar a la cadena que queremos mostrar

    int 21h
    ; INT = Interrupción (interrupt)
    ; 21h = número de interrupción de DOS
    ; Esta instrucción llama al sistema operativo DOS
    ; Como AH=09h y DX apunta a "msg", DOS muestra ese mensaje en pantalla

    ; Leer carácter del teclado
    ; Comentario del siguiente bloque

    mov ah, 01h
    ; Prepara AH con 01h (función de DOS para leer un carácter del teclado)
    ; Esta función espera a que el usuario presione una tecla

    int 21h
    ; Llama a DOS para ejecutar la función 01h
    ; El carácter ingresado se guarda automáticamente en el registro AL
    ; Ejemplo: si presionas '4', AL recibe 52 (código ASCII del '4')

    sub al, '0'
    ; SUB = subtract (restar)
    ; Resta el valor ASCII del carácter '0' (que es 48) a lo que hay en AL
    ; Ejemplo: AL = 52 (código ASCII de '4') - 48 = 4 (número real)
    ; Convierte el carácter ASCII a su valor numérico (0-9)

    mov bl, al
    ; Copia el valor numérico (que está en AL) al registro BL
    ; BL se usará como el número a convertir a binario
    ; BL = 00000100 (si el usuario ingresó 4)
    ; Usamos BL en lugar de AL porque AL se podría dañar después

    ; Mostrar mensaje de resultado
    ; Comentario explicativo

    mov ah, 09h
    ; Prepara AH para la función 09h otra vez (mostrar cadena)

    lea dx, msgRes
    ; Carga la dirección de msgRes ("Binario: ") en DX

    int 21h
    ; Muestra el mensaje "Binario: " en pantalla
    ; El cursor queda justo después de este texto, listo para mostrar los bits

    ; *** CORRECCIÓN PRINCIPAL: Mostrar bits de mayor a menor peso ***
    ; Comentario que explica la solución al problema original

    ; Para un número de 4 bits (0-15), los bits son: b3 b2 b1 b0
    ; Explicación teórica: números binarios de 4 bits
    ; b3 = bit de valor 8 (2^3)
    ; b2 = bit de valor 4 (2^2)
    ; b1 = bit de valor 2 (2^1)
    ; b0 = bit de valor 1 (2^0)

    ; Los mostramos en orden: b3, b2, b1, b0
    ; Comentario que indica que mostraremos del más significativo al menos

    mov cx, 4
    ; CX será nuestro contador del bucle
    ; Inicializa CX con 4 (mostraremos exactamente 4 bits)
    ; El bucle se repetirá 4 veces

    mov bh, 8
    ; BH = 8 en decimal = 00001000 en binario (solo 4 bits relevantes)
    ; Esta es la MÁSCARA inicial para probar el bit más significativo (bit 3)
    ; Bit 3 (valor 8): prueba si el número es >= 8
    ; Luego la máscara cambiará: 8, 4, 2, 1

mostrar_bit:
    ; ETIQUETA: marca el inicio del bucle
    ; Cada iteración prueba y muestra un bit

    test bl, bh
    ; TEST = operación AND (Y lógica) SIN modificar los operandos
    ; Hace: bl AND bh y actualiza las banderas (flags)
    ; Las banderas importantes:
    ; - ZF (Zero Flag) = 1 si el resultado es 0
    ; - ZF = 0 si el resultado es diferente de 0
    ; Ejemplo con número 4:
    ;   bl = 00000100, bh = 00001000 -> resultado = 00000000 -> ZF = 1
    ; Ejemplo con número 6:
    ;   bl = 00000110, bh = 00000100 -> resultado = 00000100 -> ZF = 0

    jz es_cero
    ; JZ = Jump if Zero (saltar si la bandera Zero está activa)
    ; Si ZF = 1 (el resultado del TEST fue 0), salta a la etiqueta "es_cero"
    ; Esto significa: el bit actual es 0
    ; Si no salta (ZF=0), continúa con la siguiente instrucción

    ; Bit = 1
    ; Comentario: si llegamos aquí, el bit es 1 (porque no saltamos)

    mov dl, '1'
    ; Prepara DL con el carácter '1' (ASCII 49)
    ; DL es el registro que usa la función 02h de DOS para mostrar caracteres

    jmp imprimir_bit
    ; JMP = salto incondicional (siempre salta)
    ; Salta a la etiqueta "imprimir_bit" para mostrar el carácter
    ; Esto evita ejecutar el código de "es_cero"

es_cero:
    ; ETIQUETA: llegamos aquí si el bit es 0

    ; Bit = 0
    ; Comentario: estamos en el caso del bit 0

    mov dl, '0'
    ; Prepara DL con el carácter '0' (ASCII 48)

imprimir_bit:
    ; ETIQUETA común para mostrar el bit (tanto si es 0 como si es 1)

    mov ah, 02h
    ; Función 02h de DOS: mostrar un carácter individual
    ; El carácter a mostrar debe estar en DL

    int 21h
    ; Llama a DOS para mostrar el carácter en pantalla
    ; Ejemplo: si el bit era 1, muestra '1'; si era 0, muestra '0'
    ; Los bits se van mostrando uno tras otro sin espacios

    shr bh, 1
    ; SHR = Shift Logical Right (desplazamiento lógico a la derecha)
    ; Desplaza todos los bits de BH una posición a la derecha
    ; El bit menos significativo se pierde, entra un 0 por la izquierda
    ; Ejemplo secuencia:
    ;   bh = 8  (00001000) -> shr -> bh = 4  (00000100)
    ;   bh = 4  (00000100) -> shr -> bh = 2  (00000010)
    ;   bh = 2  (00000010) -> shr -> bh = 1  (00000001)
    ;   bh = 1  (00000001) -> shr -> bh = 0  (00000000)
    ; Esto permite probar el siguiente bit en la próxima iteración

    loop mostrar_bit
    ; LOOP = instrucción especial de bucle en ensamblador
    ; Hace dos cosas automáticamente:
    ;   1. Decrementa CX en 1 (CX = CX - 1)
    ;   2. Si CX NO es cero, salta a la etiqueta "mostrar_bit"
    ;   3. Si CX es cero, continúa con la siguiente instrucción
    ; CX comenzó en 4, luego 3, 2, 1, 0 (total 4 iteraciones)

    ; Finalizar programa
    ; Comentario indicativo

    mov ah, 4Ch
    ; Función 4Ch de DOS: terminar el programa
    ; Es la forma correcta de finalizar un programa en DOS
    ; Devuelve el control al sistema operativo

    int 21h
    ; Ejecuta la interrupción de DOS para terminar el programa
    ; El programa se cierra y vuelves al prompt de DOS

main endp
; endp = end procedure (fin del procedimiento)
; Marca el final del procedimiento main

end main
; Fin del programa completo
; "end main" indica al ensamblador que el punto de entrada es la etiqueta "main"
