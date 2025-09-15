IDEAL
MODEL small
STACK 256

DATASEG
    msg db 'Result: $'
    number db 0

CODESEG
START:
    mov ax, @data
    mov ds, ax

    ; арифметика: 4 + 5
    mov ax, 4
    add ax, 5

    ; результат у AX = 9
    ; перетворимо в ASCII-цифру
    add al, '0'
    mov [number], al

    ; вивести текст
    mov ah, 09h
    lea dx, msg
    int 21h

    ; вивести число
    mov ah, 02h
    mov dl, [number]
    int 21h

    ; завершення
    mov ax, 4C00h
    int 21h
END START
