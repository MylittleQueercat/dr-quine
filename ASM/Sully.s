global _start
extern fopen
extern fprintf
extern fclose
extern snprintf
extern system

section .data
mode db "w", 0
name_format db "Sully_%d.s", 0
command_format db "nasm -f elf64 %s -o Sully_%d.o && gcc -nostartfiles -no-pie Sully_%d.o -o Sully_%d && rm -f Sully_%d.o && ./Sully_%d", 0
source db "global _start%1$cextern fopen%1$cextern fprintf%1$cextern fclose%1$cextern snprintf%1$cextern system%1$c%1$csection .data%1$cmode db %2$cw%2$c, 0%1$cname_format db %2$cSully_%%d.s%2$c, 0%1$ccommand_format db %2$cnasm -f elf64 %%s -o Sully_%%d.o && gcc -nostartfiles -no-pie Sully_%%d.o -o Sully_%%d && rm -f Sully_%%d.o && ./Sully_%%d%2$c, 0%1$csource db %2$c%3$s%2$c, 0%1$c%1$csection .bss%1$cname resb 32%1$ccommand resb 256%1$c%1$csection .text%1$c_start:%1$c    and rsp, -16%1$c    mov r12, %5$d%1$c    test r12, r12%1$c    js .success%1$c    lea rdi, [rel name]%1$c    mov rsi, 32%1$c    lea rdx, [rel name_format]%1$c    mov rcx, r12%1$c    xor eax, eax%1$c    call snprintf%1$c    test eax, eax%1$c    js .error%1$c    cmp eax, 32%1$c    jae .error%1$c    lea rdi, [rel name]%1$c    lea rsi, [rel mode]%1$c    call fopen%1$c    test rax, rax%1$c    jz .error%1$c    mov r13, rax%1$c    mov rdi, r13%1$c    lea rsi, [rel source]%1$c    mov rdx, 10%1$c    mov rcx, 34%1$c    lea r8, [rel source]%1$c    mov r9, 9%1$c    mov rax, r12%1$c    dec rax%1$c    sub rsp, 8%1$c    push rax%1$c    xor eax, eax%1$c    call fprintf%1$c    add rsp, 16%1$c    mov r14d, eax%1$c    mov rdi, r13%1$c    call fclose%1$c    test eax, eax%1$c    js .error%1$c    test r14d, r14d%1$c    js .error%1$c    lea rdi, [rel command]%1$c    mov rsi, 256%1$c    lea rdx, [rel command_format]%1$c    lea rcx, [rel name]%1$c    mov r8, r12%1$c    mov r9, r12%1$c    sub rsp, 8%1$c    push r12%1$c    push r12%1$c    push r12%1$c    xor eax, eax%1$c    call snprintf%1$c    add rsp, 32%1$c    test eax, eax%1$c    js .error%1$c    cmp eax, 256%1$c    jae .error%1$c    lea rdi, [rel command]%1$c    call system%1$c    test eax, eax%1$c    jnz .error%1$c.success:%1$c    xor edi, edi%1$c    jmp .exit%1$c.error:%1$c    mov edi, 1%1$c.exit:%1$c    mov eax, 60%1$c    syscall%1$c", 0

section .bss
name resb 32
command resb 256

section .text
_start:
    and rsp, -16
    mov r12, 5
    test r12, r12
    js .success
    lea rdi, [rel name]
    mov rsi, 32
    lea rdx, [rel name_format]
    mov rcx, r12
    xor eax, eax
    call snprintf
    test eax, eax
    js .error
    cmp eax, 32
    jae .error
    lea rdi, [rel name]
    lea rsi, [rel mode]
    call fopen
    test rax, rax
    jz .error
    mov r13, rax
    mov rdi, r13
    lea rsi, [rel source]
    mov rdx, 10
    mov rcx, 34
    lea r8, [rel source]
    mov r9, 9
    mov rax, r12
    dec rax
    sub rsp, 8
    push rax
    xor eax, eax
    call fprintf
    add rsp, 16
    mov r14d, eax
    mov rdi, r13
    call fclose
    test eax, eax
    js .error
    test r14d, r14d
    js .error
    lea rdi, [rel command]
    mov rsi, 256
    lea rdx, [rel command_format]
    lea rcx, [rel name]
    mov r8, r12
    mov r9, r12
    sub rsp, 8
    push r12
    push r12
    push r12
    xor eax, eax
    call snprintf
    add rsp, 32
    test eax, eax
    js .error
    cmp eax, 256
    jae .error
    lea rdi, [rel command]
    call system
    test eax, eax
    jnz .error
.success:
    xor edi, edi
    jmp .exit
.error:
    mov edi, 1
.exit:
    mov eax, 60
    syscall
