; Exp 9: Bank 3, data transfer and ADD/SUB/MUL/DIV on 73H and 54H
        ORG 0000H
        MOV PSW, #18H       ; RS1=1, RS0=1 -> Bank 3 (R0-R7 = 18H-1FH)
        MOV R6, #73H
        MOV R5, #54H
        CLR A
        ADD A, R6
        ADD A, R5
        MOV R7, A           ; ADD : R7 = C7H
        MOV A, R6
        CLR C
        SUBB A, R5
        MOV 20H, A          ; SUB : 20H = 1FH
        MOV A, R6
        MOV B, R5
        MUL AB
        MOV 21H, A          ; MUL : 21H = BCH (low)
        MOV 22H, B          ;       22H = 25H (high)  -> 25BCH
        MOV A, R6
        MOV B, R5
        DIV AB
        MOV 23H, A          ; DIV : 23H = 01H quotient
        MOV 24H, B          ;       24H = 1FH remainder
HERE:   SJMP HERE
        END
