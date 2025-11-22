section .data
    t db "True", 0xa;
    f db "False", 0xa;

section .bss
    _i: RESB 0x100c
    _i0: RESD 0x1

section .text
    global _start

_start:
    mov edx, 0x1000
    mov ecx, _i
    xor ebx, ebx
    mov eax, 0x3
    int 0x80


    xor eax, eax
    mov edx, [_i0]
    .1: cmp byte[_i+edx], 'T'
    je .2
    jl .3
    add edx, 4
    inc eax
    jmp .1
    .3: test eax, 1
    jnz .5
    jmp .6
    .2: test eax, 1
    jnz .6
    .5: mov edx, 5
    mov ecx, t
    jmp .4
    .6: mov edx, 6
    mov ecx, f
    .4:

    xor ebx, ebx
    inc ebx
    mov eax, 0x4
    int 0x80

    xor ebx, ebx
    xor eax, eax
    inc eax
    int 0x80
