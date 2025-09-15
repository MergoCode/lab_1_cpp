IDEAL
MODEL small
STACK 256
DATASEG
x DD 1., 2., 3., 4.
Y DD 2., 4., 6., 8.
N DW 4
EXC DB 0
CXY DD ?
SY DD ?
SX DD ?
MY DD ?
MX DD ?
CODESEG
START:
mov ax, @data ; Initialize DS to address
mov ds,ax ; data segment
mov cx,[N]
FINIT
FLDZ
FLDZ
FLDZ
FLDZ
FLDZ
 XOR SI,SI
 lea AX,[X]
 MOV BX,DS
 ADD AX,BX
 MOV ES,AX
NACH: ; початок циклу
FLD [DWORD PTR ES:SI] ; 1
FADD ST(5),ST ; 2
FLD ST(0) ; 3
FMUL ST,ST(0) ; 4
FADDP ST(4),ST ; 5
FLD [DWORD PTR DS:SI+010h] ; 6
FADD ST(5),ST ; 7
FLD ST(0) ; 8
FMUL ST,ST(0) ; 9
FADDP ST(4),ST ; 10
FMUL ; 11
FADD ; 12
ADD SI,4
LOOP NACH ; останній оператор циклу
FSTP [CXY]
FSTP [ SY]
FSTP [ SX]
FSTP [ MY]
FSTP [ MX]
Exit:
mov ah, 04Ch ; Exit program
mov al, [exC] ; Return exit code value
int 21h ; Call DOS. Terminate program
END Start