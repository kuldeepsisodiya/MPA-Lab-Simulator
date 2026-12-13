<h1 align="center">8051 · 8086 Lab Simulator</h1>

<p align="center"><b>Online 8051 and 8086 simulator for the MPA (Microprocessor and Applications) lab</b><br>
Keil A51 and EMU8086 syntax · runs in the browser · works offline</p>

<p align="center"><a href="https://kuldeepsisodiya.github.io/MPA-Lab-Simulator/"><b>▶ Open the simulator</b></a></p>

---

## Two modes

Switch with the **Mode** dropdown in the toolbar or **Ctrl/⌘ + Shift + M**. Each mode keeps its own workspace.

- **Practical** (default): write or paste a program, then **Build, Step or Run** it.
- **Reader**: aim, theory, reference program, expected output and viva questions for all 16 experiments, plus a question solver that writes a program from a typed question.

## Practical mode

- **8051:** registers, PSW flags, internal RAM (00–7F), ports as LEDs, timers (modes 0–3), counters, interrupts and serial output (SBUF).
- **8086:** AX–DX, SI, DI, BP, SP, segment registers, IP and flags, your DB/DW variables, data memory, `OUT` port LEDs and `INT 21H` console output.
- **Load program…** puts any lab experiment straight into the editor.
- **Breakpoints:** click a line in the listing.
- **Counter input:** Pulse T0 and Pulse T1 buttons for counter-mode programs (Exp 15).
- Clear error messages, such as "operand sizes do not match".

## Lab programs

| Folder | Experiments |
|---|---|
| [`8086/`](8086) | Exp 2–6: arithmetic, 16-bit add, 2's complement, factorial, binary→Gray |
| [`8051/`](8051) | Exp 7–16: LED blink (C), addressing modes, register banks, stack, divide, loops, counter, factorial |

## Use offline

Download the repo and open `index.html` in any browser.

---

<p align="center"><b>Made by Kuldeep Sisodiya</b></p>
