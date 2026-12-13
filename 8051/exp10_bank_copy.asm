; Exp 10: Copy R0 of Bank 0 (00H) to R0 of Bank 3 (18H)
        ORG 0000H
        MOV R0, #33H        ; Bank 0 R0 = 33H
        MOV A, R0           ; A is not banked, so it carries the value
        SETB PSW.3          ; RS0 = 1
        SETB PSW.4          ; RS1 = 1 -> Bank 3
        MOV R0, A           ; Bank 3 R0 (18H) = 33H
HERE:   SJMP HERE
        END
