#include "LPC11xx.h"

int main(void) {
	LPC_GPIO1->DIR |= (1 << 5);
	while(1)
	{
		LPC_GPIO1->DATA ^= (1 << 5); // Toggle P1_5 by using XOR
		for (int i=0; i<1000000;i++); // loop for delay
	}
}
