; Exp 11: Bank 3 + stack. After POPs: R0=33H, R1=22H, R2=11H, SP back to 2FH
        ORG 0000H
        MOV PSW, #18H       ; Bank 3
        MOV SP, #2FH        ; first PUSH goes to 30H
        MOV R0, #11H
        MOV R1, #22H
        MOV R2, #33H
        PUSH 18H            ; [30H] = 11H
        PUSH 19H            ; [31H] = 22H
        PUSH 1AH            ; [32H] = 33H, SP = 32H
        POP 18H             ; R0 = 33H  (LIFO)
        POP 19H             ; R1 = 22H
        POP 1AH             ; R2 = 11H, SP = 2FH
STOP:   SJMP STOP
        END
