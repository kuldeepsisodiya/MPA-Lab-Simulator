; Exp 13: 25 x 10 by repeated addition -> R5 = FAH (250)
        ORG 0000H
        MOV A, #0
        MOV R2, #10         ; add 10 times
AGAIN:  ADD A, #25
        DJNZ R2, AGAIN      ; R2 = R2 - 1, loop while not zero
        MOV R5, A
HERE:   SJMP HERE
        END
