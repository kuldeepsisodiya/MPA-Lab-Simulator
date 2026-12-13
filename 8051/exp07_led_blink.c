/* Exp 7: Keil project demo - blink LEDs on Port 1 (AT89C51) */
#include <reg51.h>
void delay(void);

void main(void)
{
    while (1) {
        P1 = 0xFF;      /* all LEDs ON  */
        delay();
        P1 = 0x00;      /* all LEDs OFF */
        delay();
    }
}

void delay(void)
{
    int i, j;
    for (i = 0; i < 0xFF; i++)
        for (j = 0; j < 0xFF; j++);
}
