; Exp 12: R0 / R1 -> R2 = quotient, R3 = remainder, then restore R0
        ORG 0000H
        MOV R0, #0FH
        MOV R1, #03H
        MOV A, R0
        MOV B, R1
        DIV AB              ; A = 05H, B = 00H
        MOV R2, A           ; quotient
        MOV R3, B           ; remainder
        MOV B, R1
        MUL AB              ; 5 x 3 = 15
        ADD A, R3           ; + remainder
        MOV R0, A           ; R0 = 0FH again
HERE:   SJMP HERE
        END
