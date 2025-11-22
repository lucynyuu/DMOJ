; libc
extern printf
extern scanf

section .data
    sf1: db "%lld%lld", 0
    sf2: db " %c", 0
    pf: db "%lld", 10, 0

section .bss
    N: resq 1
    W: resq 1
    dp: resq 500004
    co: resq 500004
    va: resq 500004
    p: resq 1
    c: resq 1
    idx: resq 1
    char: resb 8
    r: resq 1
    m: resq 1
    l: resq 1

section .text
    global main

max:
    cmp rsi, rdi
    mov rax, rdi
    cmovge rax, rsi
    ret

main:
    push rbp
    mov edx, W
    mov esi, N
    mov edi, sf1
    push rbx
    xor eax, eax
    sub rsp, 8
    call scanf
    jmp .2

    .1: xor eax, eax
    mov esi, char
    mov edi, sf2
    call scanf
    cmp byte [rel char], 'A'
    jz .3
    mov rax, qword [rel idx]
    mov qword [abs dp+rax*8], 0
    sub rax, 1
    mov qword [rel idx], rax
    .2: mov rax, qword [rel N]
    lea rdx, [rax-1]
    mov qword [rel N], rdx
    test rax, rax
    jnz .1
    add rsp, 8
    xor eax, eax
    pop rbx
    pop rbp
    ret

    .3: mov esi, p
    mov edx, c
    mov edi, sf1
    xor eax, eax
    add qword [rel idx], 1
    call scanf
    mov r9, qword [rel idx]
    mov r8, qword [rel p]
    mov qword [rel l], 0
    mov rsi, qword [rel c]
    add r8, qword [abs co-8+r9*8]
    add rsi, qword [abs va-8+r9*8]
    mov qword [rel r], r9
    lea rbx, [r9-1]
    mov qword [abs co+r9*8], r8
    mov qword [abs va+r9*8], rsi
    test r9, r9
    js .11
    mov r10, qword [rel W]
    mov rcx, r9
    xor r11d, r11d
    xor ebp, ebp
    xor edx, edx

    .4: mov rax, rcx
    mov rdi, r8
    sub rax, rdx
    sar rax, 1
    add rax, rdx
    sub rdi, qword [abs co+rax*8]
    cmp r10, rdi
    jl .5
    lea rcx, [rax-1]
    cmp rcx, rdx
    jl .6
    mov ebp, 1
    jmp .4
    .5: lea rdx, [rax+1]
    cmp rdx, rcx
    jg .9
    mov r11d, 1
    jmp .4
    .6: mov qword [rel m], rax
    test r11b, r11b
    jnz .10
    .7: mov qword [rel r], rcx
    .8: mov rax, qword [abs dp+rbx*8]
    sub rsi, qword [abs va+rdx*8]
    mov edi, pf
    cmp rsi, rax
    cmovl rsi, rax
    xor eax, eax
    mov qword [abs dp+r9*8], rsi
    call printf
    jmp .2
    .9: mov qword [rel m], rax
    mov r11d, ebp
    .10: mov qword [rel l], rdx
    test r11b, r11b
    jz .8
    jmp .7
    .11: xor edx, edx
    jmp .8
