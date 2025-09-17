section .boot
bits 32
global start
extern kmain

align 4
; Multiboot header
mboot:
    ; Magic number
    dd 0x1BADB002
    ; Flags
    dd 0x00
    ; Checksum
    dd - (0x1BADB002 + 0x00)

start:
    cli
    lgdt [gdt_descriptor]
    jmp 0x08:protected_mode

protected_mode:
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax
    mov edi, 0xb8000
    mov esi, msg
    call print_string
    call kmain
    hlt

print_string:
    mov ah, 0x0f
.loop:
    lodsb
    cmp al, 0
    je .done
    mov [edi], ax
    add edi, 2
    jmp .loop
.done:
    ret

msg db 'Hello from bootloader!', 0

section .gdt
gdt_start:
    dq 0
gdt_code:
    dw 0xFFFF
    dw 0
    db 0
    db 0x9A
    db 0xCF
    db 0
gdt_data:
    dw 0xFFFF
    dw 0
    db 0
    db 0x92
    db 0xCF
    db 0
gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1
    dd gdt_start
