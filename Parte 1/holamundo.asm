bits 64              ;Define que el código es para arquitectura de 64 bits
default rel          ;Usa direcciones relativas por defecto (necesario en 64 bits)

segment .data        ;Sección para datos estáticos
msg db "hola mundo!", 0x0D, 0x0A, 0  ; Cadena + salto de línea + null terminator

segment .text        ;Sección de código
global main          ;Expone la etiqueta 'main' como punto de entrada
extern ExitProcess   ;Importa ExitProcess de Windows
extern printf        ;Importa printf

main:                ;Punto de entrada
    push rbp         ;Guarda el puntero base anterior
    mov rbp, rsp     ;Establece nuevo marco de pila
    sub rsp, 32      ;Reserva espacio en pila (por convención de Windows)

    lea rcx, [msg]   ;Carga la dirección de msg en RCX (1er argumento en Windows x64)
    call printf      ;Llama a printf(msg)

    xor rax, rax     ;Retorno 0 (código de salida)
    call ExitProcess ;Finaliza programa

