; Exp 6: Binary to Gray. Gray = B XOR (B >> 1). 10101100 -> 11111010 (FAH)
.model small
.stack 100h
.data
BINARY db 10101100b
GRAY   db ?
.code
mov ax, @data
mov ds, ax
mov al, BINARY
mov bl, al
shr bl, 1             ; 01010110
xor al, bl            ; 11111010
mov GRAY, al
out 2, al
mov ah, 4ch
int 21h
end
