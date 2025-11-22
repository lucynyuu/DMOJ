section .data
    op1 db "ignore", 0xa
    op2 db "answer", 0xa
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

    ; This is painfully bad but I wanna see how other people did it much better so I can imrpove
    push ebp
    mov ebp, esp
    call scan
    mov dword [ebp+0x4], eax
    call scan
    mov dword [ebp+0x8], eax
    call scan
    mov ebx, eax
    call scan
    mov dword [ebp-0x10], eax
    cmp dword [ebp+0x4], 0x8
    jl .ou2
    cmp dword [ebp-0x10], 0x8
    jl .ou2
    cmp dword [ebp+0x8], ebx
    jne .ou2
    .ou1:
        mov ecx, op1
        jmp .ou
    .ou2:
        mov ecx, op2
    .ou:
        mov edx, 0x7
        xor ebx, ebx
        inc ebx
        mov eax, 0x4
        int 0x80

    pop ebp

    xor ebx, ebx
    xor eax, eax
    inc eax
    int 0x80
