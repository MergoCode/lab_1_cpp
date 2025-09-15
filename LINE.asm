MODEL SMALL
STACK 256
DATASEG
CODESEG
start:
mov ax,0013h ;
int 10h ;
mov cx,100 ; встановлюємо значення координати x пікселя
mov dx,100 ; встановлюємо значення координати y пікселя
draw: ; початок циклу виведення на екран пікселя
dec dx
dec cx
mov al,26 ; вибір кольору пікселя
mov ah,0Ch
int 10h
loop draw ; оператор циклу виведення на екран пікселя
ex:
mov ah,1
int 16h
jz ex
mov ax,0003h
int 10h
mov ah,04Ch
int 021h
END Start
