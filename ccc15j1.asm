section .data
    op1 db "Before", 0xa
    op2 db "After", 0xa
    op3 db "Special", 0xa
section .bss
    I_SIZE equ 0x8
    _i: RESB I_SIZE
    _i0: RESB 0x1

section .text
    global _start

scan: ; I hate IO so thank you https://dmoj.ca/user/d
    mov edx, [_i0]
    movzx eax, byte[_i+edx]
    .1: inc edx
    cmp byte[_i+edx], '0'
    jl .2
    lea ecx, [eax+eax*4]
    movzx eax, byte[_i+edx]
    lea eax, [eax+ecx*2-480]
    jmp .1
    .2: sub eax, 0x30
    inc edx
    mov [_i0], edx
    ret

_start:
    mov edx, I_SIZE
    mov ecx, _i
    xor ebx, ebx
    mov eax, 0x3
    int 0x80

    call scan
    mov ebx, eax
    call scan
    shl ebx, 0x3
    imul ebx, 0x4
    add eax, ebx
    cmp eax, 0x52
    jg .ou2
    je .ou3

    .ou1:
        mov edx, 0x7
        mov ecx, op1
        jmp .ou
    .ou2:
        mov edx, 0x6
        mov ecx, op2
        jmp .ou
    .ou3:
        mov edx, 0x8
        mov ecx, op3
    .ou:
        xor ebx, ebx
        inc ebx
        mov eax, 0x4
        int 0x80

    xor ebx, ebx
    xor eax, eax
    inc eax
    int 0x80
