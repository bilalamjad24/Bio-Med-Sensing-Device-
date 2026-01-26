#include "blinky.h"

static void delay(void)
{
	for (volatile uint32_t i = 0; i < 200000; i++)
	{
		// Simple delay loop
	};
}

void blinky_test()
{
	// Enable GPIOA clock
	RCC->AHB1ENR |= RCC_AHB1ENR_GPIOAEN;

	// Configure PA6 as General Purpose Output
	GPIOA->MODER &= ~(3U << (6 * 2)); // Clear mode bits for PA6
	GPIOA->MODER |= (1U << (6 * 2));  // Set PA6 as output

	while (1)
	{
		GPIOA->ODR &= ~(1U << 6); // LED ON (assuming active low)
		delay();
		GPIOA->ODR |= (1U << 6); // LED OFF
		delay();
	}
}
