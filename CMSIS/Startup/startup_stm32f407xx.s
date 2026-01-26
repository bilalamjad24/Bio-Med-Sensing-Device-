.syntax unified
.cpu cortex-m4
.fpu softvfp
.thumb

/* Vector Table */
.section .isr_vector, "a", %progbits
.type g_pfnVectors, %object
.size g_pfnVectors, .-g_pfnVectors

g_pfnVectors:
    .word _estack                          /* Initial Stack Pointer */
    .word Reset_Handler                   /* Reset Handler */
    .word NMI_Handler                     /* NMI Handler */
    .word HardFault_Handler               /* Hard Fault Handler */
    .word MemManage_Handler               /* MPU Fault Handler */
    .word BusFault_Handler                /* Bus Fault Handler */
    .word UsageFault_Handler              /* Usage Fault Handler */
    .word 0                              /* Reserved */
    .word 0                              /* Reserved */
    .word 0                              /* Reserved */
    .word 0                              /* Reserved */
    .word SVC_Handler                     /* SVCall Handler */
    .word DebugMon_Handler                /* Debug Monitor Handler */
    .word 0                              /* Reserved */
    .word PendSV_Handler                  /* PendSV Handler */
    .word SysTick_Handler                 /* SysTick Handler */

    /* External Interrupts */
    .word WWDG_IRQHandler                 /* Window Watchdog */
    .word PVD_IRQHandler                  /* PVD through EXTI Line detection */
    .word TAMP_STAMP_IRQHandler           /* Tamper and TimeStamp */
    .word RTC_WKUP_IRQHandler             /* RTC Wakeup */
    .word FLASH_IRQHandler                /* Flash */
    .word RCC_IRQHandler                  /* RCC */
    .word EXTI0_IRQHandler                /* EXTI Line0 */
    .word EXTI1_IRQHandler                /* EXTI Line1 */
    .word EXTI2_IRQHandler                /* EXTI Line2 */
    .word EXTI3_IRQHandler                /* EXTI Line3 */
    .word EXTI4_IRQHandler                /* EXTI Line4 */
    .word DMA1_Stream0_IRQHandler         /* DMA1 Stream 0 */
    .word DMA1_Stream1_IRQHandler         /* DMA1 Stream 1 */
    .word DMA1_Stream2_IRQHandler         /* DMA1 Stream 2 */
    .word DMA1_Stream3_IRQHandler         /* DMA1 Stream 3 */
    .word DMA1_Stream4_IRQHandler         /* DMA1 Stream 4 */
    .word DMA1_Stream5_IRQHandler         /* DMA1 Stream 5 */
    .word DMA1_Stream6_IRQHandler         /* DMA1 Stream 6 */
    .word ADC_IRQHandler                  /* ADC1, ADC2 and ADC3s */
    /* Add all others as needed... */

    /* Fill to the expected size */
    /* For brevity, interrupts after ADC are omitted here, add all 82 IRQs as needed */

    .size g_pfnVectors, .-g_pfnVectors

/* Stack top */
.section .stack
    .space 0x4000
_estack = . + 0x4000

/* Reset Handler */
.section .text.Reset_Handler
.global Reset_Handler
.type Reset_Handler, %function

Reset_Handler:
    /* Initialize stack pointer */
    ldr sp, =_estack

    /* Call SystemInit (optional, implement if needed) */
    bl SystemInit

    /* Call main */
    bl main

    /* Infinite loop if main returns */
    b .

/* Default interrupt handlers */
.macro WEAK_DEFAULT_HANDLER name
    .weak \name
    .type \name, %function
\name:
    b .
.endm

/* Declare weak handlers */
WEAK_DEFAULT_HANDLER(NMI_Handler)
WEAK_DEFAULT_HANDLER(HardFault_Handler)
WEAK_DEFAULT_HANDLER(MemManage_Handler)
WEAK_DEFAULT_HANDLER(BusFault_Handler)
WEAK_DEFAULT_HANDLER(UsageFault_Handler)
WEAK_DEFAULT_HANDLER(SVC_Handler)
WEAK_DEFAULT_HANDLER(DebugMon_Handler)
WEAK_DEFAULT_HANDLER(PendSV_Handler)
WEAK_DEFAULT_HANDLER(SysTick_Handler)

/* Other IRQ handlers weakly declared */
WEAK_DEFAULT_HANDLER(WWDG_IRQHandler)
WEAK_DEFAULT_HANDLER(PVD_IRQHandler)
WEAK_DEFAULT_HANDLER(TAMP_STAMP_IRQHandler)
WEAK_DEFAULT_HANDLER(RTC_WKUP_IRQHandler)
WEAK_DEFAULT_HANDLER(FLASH_IRQHandler)
WEAK_DEFAULT_HANDLER(RCC_IRQHandler)
WEAK_DEFAULT_HANDLER(EXTI0_IRQHandler)
WEAK_DEFAULT_HANDLER(EXTI1_IRQHandler)
WEAK_DEFAULT_HANDLER(EXTI2_IRQHandler)
WEAK_DEFAULT_HANDLER(EXTI3_IRQHandler)
WEAK_DEFAULT_HANDLER(EXTI4_IRQHandler)
WEAK_DEFAULT_HANDLER(DMA1_Stream0_IRQHandler)
WEAK_DEFAULT_HANDLER(DMA1_Stream1_IRQHandler)
WEAK_DEFAULT_HANDLER(DMA1_Stream2_IRQHandler)
WEAK_DEFAULT_HANDLER(DMA1_Stream3_IRQHandler)
WEAK_DEFAULT_HANDLER(DMA1_Stream4_IRQHandler)
WEAK_DEFAULT_HANDLER(DMA1_Stream5_IRQHandler)
WEAK_DEFAULT_HANDLER(DMA1_Stream6_IRQHandler)
WEAK_DEFAULT_HANDLER(ADC_IRQHandler)

/* SystemInit weak function stub if not implemented */
.section .text
.global SystemInit
.type SystemInit, %function
SystemInit:
    bx lr
