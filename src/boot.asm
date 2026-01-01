BITS 32
SECTION .multiboot
align 4
dd 0x1BADB002
dd 0
dd -(0x1BADB002)

SECTION .text
global _start
extern kernel_main

_start:
    call kernel_main
    cli
    hlt
