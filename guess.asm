section .data
    msg     db "Guess a number (1-5): ", 10
    msglen  equ $ - msg

    correct db "Correct!", 10
    high    db "Too High!", 10
    low     db "Too Low!", 10

section .bss
    input   resb 2

section .text
global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, msglen
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, input
    mov rdx, 2
    syscall

    mov al, [input]
    sub al, '0'

    mov bl, 3
    cmp al, bl
    je correct_label
    ja high_label
    jb low_label

correct_label:
    mov rsi, correct
    jmp print

high_label:
    mov rsi, high
    jmp print

low_label:
    mov rsi, low

print:
    mov rax, 1
    mov rdi, 1
    mov rdx, 10
    syscall

    mov rax, 60
    xor rdi, rdi
    syscall
