; Exp 15: Timer0 as COUNTER, mode 1, count 10 pulses on pin T0 (P3.4)
; TMOD = 0000 0101 = 05H -> GATE=0, C/T=1 (counter), M1M0=01 (mode 1)
; (The manual writes 06H, which is mode 2. Both reach 10 the same way.)
; In Keil: Peripherals > Timer > Timer 0, toggle the T0 pin 10 times.
        ORG 0000H
        MOV TMOD, #05H
        MOV TH0, #00H
        MOV TL0, #00H
BACK:   SETB TR0            ; start counting
        MOV A, TL0          ; read the count
        MOV P1, A           ; show it on Port 1
        CJNE A, #10, BACK   ; until 10 pulses
        CLR TR0             ; stop. TL0 = P1 = 0AH
HERE:   SJMP HERE
        END
