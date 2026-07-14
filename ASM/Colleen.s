global _start
extern dprintf

section .data
; This comment is outside the entry point and its routine.
source db "global _start%1$cextern dprintf%1$c%1$csection .data%1$c; This comment is outside the entry point and its routine.%1$csource db %2$c%3$s%2$c, 0%1$c%1$csection .text%1$c_start:%1$c    ; This comment is inside the entry point.%1$c    call print_source%1$c    mov rdi, rax%1$c    mov rax, 60%1$c    syscall%1$c%1$cprint_source:%1$c    push rbp%1$c    mov rbp, rsp%1$c    mov rdi, 1%1$c    lea rsi, [rel source]%1$c    mov rdx, 10%1$c    mov rcx, 34%1$c    lea r8, [rel source]%1$c    mov r9, 9%1$c    xor eax, eax%1$c    call dprintf%1$c    test eax, eax%1$c    setl al%1$c    movzx eax, al%1$c    leave%1$c    ret%1$c", 0

section .text
_start:
    ; This comment is inside the entry point.
    call print_source
    mov rdi, rax
    mov rax, 60
    syscall

print_source:
    push rbp
    mov rbp, rsp
    mov rdi, 1
    lea rsi, [rel source]
    mov rdx, 10
    mov rcx, 34
    lea r8, [rel source]
    mov r9, 9
    xor eax, eax
    call dprintf
    test eax, eax
    setl al
    movzx eax, al
    leave
    ret
