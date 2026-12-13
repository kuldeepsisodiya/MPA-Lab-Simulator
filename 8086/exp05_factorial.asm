; Exp 5: Factorial. 5! = 120 = 78H
.model small
.stack 100h
.data
NUM    dw 5
RESULT dw ?
.code
mov ax, @data
mov ds, ax
mov cx, NUM           ; counter = 5
mov ax, 1             ; result = 1
FACTORIAL:
    mul cx            ; DX:AX = AX x CX
    loop FACTORIAL    ; CX = CX - 1, repeat while CX != 0
mov RESULT, ax
out 2, al             ; 78H
mov ah, 4ch
int 21h
end
