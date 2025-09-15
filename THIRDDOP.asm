.MODEL small
.STACK 256

.DATA
    ; координати для прямокутника
    x1 DW ?
    y1 DW ?
    x2 DW ?
    y2 DW ?

.CODE
start:
    ; графічний режим 13h (320x200, 256 кольорів)
    mov ax, 13h
    int 10h

    ; ----------------
    ; Малюємо квадрат – стіни будинку
    mov word ptr x1, 100
    mov word ptr y1, 120
    mov word ptr x2, 160
    mov word ptr y2, 160
    mov al, 6       ; коричневий
    call DrawRect

    ; Малюємо дах – простий трикутник (червоний)
    ; просто лінії від (100,120) до (160,120) і до (130,80)
    mov cx, 100
    mov dx, 120
    mov bx, 160
    mov si, 120
    mov al, 4
    call DrawLine   ; нижня основа

    mov cx, 100
    mov dx, 120
    mov bx, 130
    mov si, 80
    mov al, 4
    call DrawLine   ; ліва сторона

    mov cx, 160
    mov dx, 120
    mov bx, 130
    mov si, 80
    mov al, 4
    call DrawLine   ; права сторона

    ; Малюємо вікно (синій)
    mov word ptr x1, 115
    mov word ptr y1, 135
    mov word ptr x2, 135
    mov word ptr y2, 150
    mov al, 9
    call DrawRect

    ; ----------------
    ; чекаємо клавішу
    mov ah, 0
    int 16h

    ; повертаємось у текстовий режим
    mov ax, 03h
    int 10h

    ; завершення
    mov ax, 4C00h
    int 21h

; -------------------------
; PutPixel – ставить піксель
; Вхід: CX=x, DX=y, AL=колір
PutPixel:
    mov ah, 0Ch
    mov bh, 0
    int 10h
    ret

; -------------------------
; DrawRect – прямокутник (змінні x1,y1,x2,y2)
; AL = колір
DrawRect:
    mov dx, y1
RowLoop:
    mov cx, x1
ColLoop:
    call PutPixel
    inc cx
    cmp cx, x2
    jle ColLoop

    inc dx
    cmp dx, y2
    jle RowLoop
    ret

; -------------------------
; DrawLine – лінія (дуже простий варіант тільки для горизонт/вертик)
; Вхід: (CX,DX) -> (BX,SI), AL=колір
DrawLine:
    ; якщо y однакові -> горизонтальна
    cmp dx, si
    jne VertLine

HorizLine:
    ; цикл по x
    mov di, cx
HorizLoop:
    mov cx, di
    mov dx, si
    call PutPixel
    inc di
    cmp di, bx
    jle HorizLoop
    ret

VertLine:
    ; цикл по y
    mov di, dx
VertLoop:
    mov dx, di
    call PutPixel
    inc di
    cmp di, si
    jle VertLoop
    ret

END start
