.MODEL small
.STACK 100h
.CODE
start:
    mov ax,13h
    int 10h

    mov si,80
body_y:
    mov cx,50
body_x:
    mov ah,0Ch
    mov al,4
    mov dx,si
    int 10h
    inc cx
    cmp cx,200
    jle body_x
    inc si
    cmp si,100
    jle body_y

    mov si,60
roof_y:
    mov cx,80
roof_x:
    mov ah,0Ch
    mov al,2
    mov dx,si
    int 10h
    inc cx
    cmp cx,170
    jle roof_x
    inc si
    cmp si,80
    jle roof_y

    mov si,65
win1_y:
    mov cx,85
win1_x:
    mov ah,0Ch
    mov al,3
    mov dx,si
    int 10h
    inc cx
    cmp cx,115
    jle win1_x
    inc si
    cmp si,75
    jle win1_y

    mov si,65
win2_y:
    mov cx,135
win2_x:
    mov ah,0Ch
    mov al,3
    mov dx,si
    int 10h
    inc cx
    cmp cx,165
    jle win2_x
    inc si
    cmp si,75
    jle win2_y

    mov bx,80
    mov di,110
    call draw_wheel

    mov bx,170
    mov di,110
    call draw_wheel

wait_key:
    mov ah,1
    int 16h
    jz wait_key

    mov ah,0
    int 16h

    mov ax,3
    int 10h

    mov ax,4C00h
    int 21h

draw_wheel proc
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov si,-10

wheel_y_loop:
    mov di,-10

wheel_x_loop:
    mov ax,si
    mul ax
    mov dx,ax
    mov ax,di
    mul ax
    add ax,dx
    cmp ax,100
    ja skip_pixel

    mov ah,0Ch
    mov al,8
    mov cx,bx
    add cx,di
    mov dx,110
    add dx,si
    int 10h

skip_pixel:
    inc di
    cmp di,10
    jle wheel_x_loop
    inc si
    cmp si,10
    jle wheel_y_loop

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
draw_wheel endp

end start