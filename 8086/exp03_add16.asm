; Exp 3: Add two 16-bit numbers from memory. 1234H + 5678H = 68ACH
.model small
.stack 100h
.data
NUM1   dw 1234h
NUM2   dw 5678h
RESULT dw ?
.code
mov ax, @data
mov ds, ax
mov ax, NUM1          ; AX = 1234H
add ax, NUM2          ; AX = 68ACH
mov RESULT, ax
mov al, byte ptr RESULT   ; low byte ACH to the LEDs
out 2, al
mov ah, 4ch
int 21h
end
