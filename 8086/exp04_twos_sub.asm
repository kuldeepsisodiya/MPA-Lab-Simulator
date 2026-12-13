; Exp 4: 8-bit subtraction by 2's complement. 25H - 10H = 15H (CF = 1 means positive)
.model small
.stack 100h
.data
NUM1   db 25h
NUM2   db 10h
RESULT db ?
.code
mov ax, @data
mov ds, ax
mov al, NUM1
mov bl, NUM2
not bl                ; 1's complement: EFH
inc bl                ; 2's complement: F0H
add al, bl            ; 25H + F0H = 115H -> AL = 15H, CF = 1
mov RESULT, al
out 2, al
mov ah, 4ch
int 21h
end
