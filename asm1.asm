section .data

section .bss
    _o: RESB 0x40
    _i: RESB 0x100c
    _i0: RESD 0x1
    _o0: RESD 0x1

section .text
    global _start

_si:
    mov edx, [_i0]
    cmp byte[_i+edx], '-'
    jne .3
    inc edx
    .3: movzx eax, byte[_i+edx]
    .1: inc edx
    cmp byte[_i+edx], '0'
    jl .2
    lea ebx, [eax+eax*4]
    movzx eax, byte[_i+edx]
    lea eax, [eax+ebx*2-480]
    jmp .1
    .2: sub eax, 0x30
    mov ebx, [_i0]
    cmp byte[_i+ebx], '-'
    jne .4
    neg eax
    .4: inc edx
    mov [_i0], edx
    ret

_pi:
    xor edi, edi
    mov ebx, 0xa
    cmp eax, 0
    jge .1
    mov edx, [_o0]
    mov byte[_o+edx], 0x2d
    inc edx
    mov [_o0], edx
    neg eax
    .1: xor edx, edx
    div ebx
    add dl, 0x30
    mov [_o+0x1040+edi], dl
    inc edi
    cmp eax, 0x0
    jnz .1
    mov ebx, [_o0]
    .2: mov al, [_o+0x1040+edi-1]
    mov [_o+ebx], al
    inc ebx
    dec edi
    jnz .2
    mov byte[_o+ebx], 0x20
    inc ebx
    ret

_start:
    mov edx, 0x1000
    mov ecx, _i
    xor ebx, ebx
    mov eax, 0x3
    int 0x80

    mov esi, -129
    mov edi, 128
    call _si
    mov ecx, eax
    .loop: call _si
    cmp eax, esi
    jle .1
    mov esi, eax
    .1: cmp eax, edi
    jge .2
    mov edi, eax
    .2: dec ecx
    jnz .loop

    mov eax, edi
    call _pi
    mov [_o0], ebx
    mov eax, esi
    call _pi
    mov byte[_o+ebx], 0xa
    inc ebx
    mov [_o0], ebx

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
