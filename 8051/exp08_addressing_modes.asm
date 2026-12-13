; Exp 8: 8051 addressing modes. Ends with [40H]=99H, [45H]=12H, [50H]=AAH, A=3FH
        ORG 0000H
        MOV A, #3FH         ; Immediate  : data is in the instruction
        MOV R2, #12H        ; Immediate into a register
        MOV 45H, R2         ; Direct     : RAM 45H = 12H
        MOV R5, A           ; Register   : R5 = 3FH
        MOV 40H, #99H       ; Direct     : RAM 40H = 99H
        MOV R0, #50H        ; R0 holds an address
        MOV @R0, #0AAH      ; Reg-indirect: RAM[50H] = AAH
        MOV DPTR, #TABLE
        MOV A, #01H
        MOVC A, @A+DPTR     ; Indexed    : A = TABLE[1] = 22H
        SWAP A              ; Implied    : A = 22H (nibbles swapped)
        MOV A, R5           ; A = 3FH again
HERE:   SJMP HERE
TABLE:  DB 11H, 22H, 33H
        END
