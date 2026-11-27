[org 0x7c00]
[bits 16]

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00
    sti

    mov si, boot_msg
    call print_string

    ; Load kernel from disk (sector 2 onward) to 0x1000
    mov ah, 0x02              ; BIOS read sectors
    mov al, 10                ; sectors to read
    mov ch, 0                 ; cylinder
    mov dh, 0                 ; head
    mov cl, 2                 ; sector 2
    mov bx, 0x1000            ; destination ES:BX
    int 0x13
    jc disk_error

    ; Enable A20 line
    call enable_a20

    ; Load GDT and enter protected mode
    cli
    lgdt [gdt_descriptor]
    mov eax, cr0
    or eax, 1
    mov cr0, eax
    jmp 0x08:protected_mode

[bits 32]
protected_mode:
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax
    mov esp, 0x90000

    jmp 0x1000

[bits 16]
disk_error:
    mov si, disk_err_msg
    call print_string
    jmp $

print_string:
    lodsb
    or al, al
    jz .done
    mov ah, 0x0e
    int 0x10
    jmp print_string
.done:
    ret

enable_a20:
    in al, 0x64
    test al, 2
    jz .a20_ready
    mov al, 0xd1
    out 0x64, al
.a20_ready:
    mov al, 0xdf
    out 0x60, al
    ret

boot_msg: db 'BharatOS bootloader: loading kernel...', 13, 10, 0
disk_err_msg: db 'Disk read error!', 13, 10, 0

; GDT
gdt_start:
    dq 0x0000000000000000     ; null descriptor
    dq 0x00cf9a000000ffff     ; code segment
    dq 0x00cf92000000ffff     ; data segment
gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1
    dd gdt_start

; Pad to 510 bytes and add boot signature
times 510-($-$$) db 0
dw 0xaa55
