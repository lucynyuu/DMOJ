section .data

section .bss
    _o: RESB 0x18
    _i: RESB 0x1c
    _i0: RESD 0x1

section .text
    global _start

scan: ; put _i in eax ; destroys ecx,edx ; Thank you https://dmoj.ca/user/d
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
    mov edx, 0x1c
    mov ecx, _i
    xor ebx, ebx
    mov eax, 0x3
    int 0x80

    call scan
    mov ebx, eax
    call scan

    shl ebx, 3
    ; lea eax, [eax+eax*2]
    imul eax, 3
    ; lea eax, [eax+ebx-28]
    add eax, ebx
    sub eax, 28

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
