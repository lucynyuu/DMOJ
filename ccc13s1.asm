section .data

section .bss
    _i: resb 0x1c
    _i0: resd 1
    _o: resb 0x40-0x1c
    _o0: resd 1
    map: resb 0xb

section .text
    global _start

_su:
    mov edx, [_i0]
    movzx eax, byte [_i+edx]
    .1: inc edx
    cmp byte [_i+edx], '0'
    jl .2
    lea ebx, [eax+eax*4]
    movzx eax, byte [_i+edx]
    lea eax, [eax+ebx*2-480]
    jmp .1
    .2: sub eax, 0x30
    inc edx
    mov [_i0], edx
    ret

_pu:
    xor edi, edi
    mov ebx, 0xa
    .1: xor edx, edx
    div ebx
    add dl, 0x30
    mov [_o+0x40+edi], dl
    inc edi
    cmp eax, 0x0
    jnz .1
    mov ebx, [_o0]
    .2: mov al, [_o+0x40+edi-1]
    mov [_o+ebx], al
    inc ebx
    dec edi
    jnz .2
    mov byte [_o+ebx], 0xa
    inc ebx
    mov [_o0], ebx
    ret

_start:
    mov edx, 0x10
    mov ecx, _i
    xor ebx, ebx
    mov eax, 0x3
    int 0x80

    call _su
    mov esi, eax
    add esi, 1
    mov ebx, -858993459
    .3: mov dword [map+4], 0
    mov dword [map], 0
    mov dword [map+7], 0
    test esi, esi
    jle .4
    mov ecx, esi
    jmp .1
    .2: mov byte map[edx], 1
    cmp ecx, 9
    jle .4
    mov ecx, edi
    .1: mov eax, ecx
    mul ebx
    shr edx, 3
    lea eax, [edx+edx*4]
    mov edi, edx
    mov edx, ecx
    add eax, eax
    sub edx, eax
    cmp byte map[edx], 0
    je .2
    add esi, 1
    jmp .3
    .4: mov eax, esi
    call _pu

    mov edx, [_o0]
    mov ecx, _o
    xor ebx, ebx
    inc ebx
    mov eax, 0x4
    int 0x80

    xor ebx, ebx
    xor eax, eax
    inc eax
    int 0x80
