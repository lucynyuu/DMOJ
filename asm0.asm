section .data

section .bss
    _o: RESB 0x18
    _i: RESB 0x1c
    _i0: RESD 0x1

section .text
    global _start

scan: ; put _i in ebx ; destroys ecx,edx ; Thank you https://dmoj.ca/user/d
    mov edx, [_i0]
    movzx ebx, byte[_i+edx]
    .1: inc edx
    cmp byte[_i+edx], '0'
    jl .2
    lea ecx, [ebx+ebx*4]
    movzx ebx, byte[_i+edx]
    lea ebx, [ebx+ecx*2-480]
    jmp .1
    .2: sub ebx, 0x30
    inc edx
    mov [_i0], edx
    add eax, ebx
    ret

_start:
    mov edx, 0x1c
    mov ecx, _i
    xor ebx, ebx
    mov eax, 0x3
    int 0x80

    xor eax, eax
    call scan
    call scan
    call scan

    mov ebx, 3
    xor edx, edx
    div ebx

    xor ecx, ecx
    mov ebx, 0xa
    .1: xor edx, edx
    div ebx
    add dl, 0x30
    mov [_o+0xc+ecx], dl
    inc ecx
    cmp eax, 0x0
    jnz .1
    xor ebx, ebx
    .2: mov al, [_o+0xc+ecx-1]
    mov [_o+ebx], al
    inc ebx
    dec ecx
    jnz .2
    mov byte[_o+ebx], 0xa
    inc ebx

    mov edx, ebx
    mov ecx, _o
    xor ebx, ebx
    inc ebx
    mov eax, 0x4
    int 0x80

    xor eax, eax
    inc eax
    xor ebx, ebx
    int 0x80
