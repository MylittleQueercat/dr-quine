%define FILE "Grace_kid.s"
%define FORMAT "%%define FILE %2$cGrace_kid.s%2$c%1$c%%define FORMAT %2$c%3$s%2$c%1$c%%define ENTRY _start%1$c%1$cglobal ENTRY%1$cextern open%1$cextern dprintf%1$cextern close%1$c%1$csection .data%1$c; Grace writes its source without reading itself.%1$cfilename db FILE, 0%1$cformat db FORMAT, 0%1$c%1$csection .text%1$cENTRY:%1$c    and rsp, -16%1$c    lea rdi, [rel filename]%1$c    mov rsi, 577%1$c    mov rdx, 420%1$c    xor eax, eax%1$c    call open%1$c    test eax, eax%1$c    js .error%1$c    mov r12d, eax%1$c    mov edi, r12d%1$c    lea rsi, [rel format]%1$c    mov rdx, 10%1$c    mov rcx, 34%1$c    lea r8, [rel format]%1$c    xor eax, eax%1$c    call dprintf%1$c    mov r13d, eax%1$c    mov edi, r12d%1$c    call close%1$c    test eax, eax%1$c    js .error%1$c    test r13d, r13d%1$c    js .error%1$c    xor edi, edi%1$c    jmp .exit%1$c.error:%1$c    mov edi, 1%1$c.exit:%1$c    mov eax, 60%1$c    syscall%1$c"
%define ENTRY _start

global ENTRY
extern open
extern dprintf
extern close

section .data
; Grace writes its source without reading itself.
filename db FILE, 0
format db FORMAT, 0

section .text
ENTRY:
    and rsp, -16
    lea rdi, [rel filename]
    mov rsi, 577
    mov rdx, 420
    xor eax, eax
    call open
    test eax, eax
    js .error
    mov r12d, eax
    mov edi, r12d
    lea rsi, [rel format]
    mov rdx, 10
    mov rcx, 34
    lea r8, [rel format]
    xor eax, eax
    call dprintf
    mov r13d, eax
    mov edi, r12d
    call close
    test eax, eax
    js .error
    test r13d, r13d
    js .error
    xor edi, edi
    jmp .exit
.error:
    mov edi, 1
.exit:
    mov eax, 60
    syscall
