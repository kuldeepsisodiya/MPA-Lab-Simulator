; Exp 16: Factorial of 5 using MUL AB.  5! = 120 = 78H in R5
        ORG 0000H
        MOV A, #01H         ; start with A = 1 (not 0, or every product is 0)
        MOV R2, #05H        ; N = 5, so the loop runs 5 times
        MOV R0, #00H        ; counter R0 = 0
AGAIN:  INC R0              ; R0 = 1, 2, 3, 4, 5
        MOV B, R0           ; MUL AB needs the second number in B
        MUL AB              ; A = A x B (low byte in A, high byte in B)
        DJNZ R2, AGAIN      ; repeat until R2 = 0
        MOV R5, A           ; R5 = 78H (120)
HERE:   SJMP HERE           ; stop here (the 8051 has no HLT)
        END
