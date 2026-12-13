; Exp 14: 1 + 2 + ... + 10 = 55 = 37H in R5
        ORG 0000H
        CLR A
        MOV R2, #0AH
LOOP:   ADD A, R2
        DJNZ R2, LOOP
        MOV R5, A
HERE:   SJMP HERE
        END
