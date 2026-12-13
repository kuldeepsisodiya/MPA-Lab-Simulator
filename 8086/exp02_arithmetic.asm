; Exp 2: Arithmetic - ADD, SUB, MUL, DIV, ADC, SBB  (EMU8086 / EasyCPU)
.model small
.stack 100h
.data
.code
mov ax, @data
mov ds, ax

mov al, 5          ; ADD : 5 + 3 = 08H
add al, 3
out 2, al

mov al, 8          ; SUB : 8 - 3 = 05H
sub al, 3
out 2, al

mov al, 5          ; MUL : AX = AL x BL = 5 x 3 = 000FH
mov bl, 3
mul bl
out 2, al

mov ax, 20         ; DIV : AX / BL -> AL = 04H (quotient), AH = 00H (remainder)
mov bl, 5
div bl
out 2, al

stc                ; ADC : CF = 1, so 5 + 3 + 1 = 09H
mov al, 5
adc al, 3
out 2, al

stc                ; SBB : CF = 1, so 8 - 3 - 1 = 04H
mov al, 8
sbb al, 3
out 2, al

mov ah, 4ch
int 21h
end
