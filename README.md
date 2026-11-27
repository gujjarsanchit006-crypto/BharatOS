# BharatOS

BharatOS ek minimal x86 operating system project hai jo scratch se banaya ja raha hai.

## Kya hai isme

- 16-bit real mode bootloader (`boot/boot.asm`)
- A20 line enable aur protected mode entry
- 32-bit C kernel (`kernel/kernel.c`)
- VGA text-mode output
- QEMU/VirtualBox ke liye bootable image

## Requirements

- Linux/WSL2
- `nasm`
- `gcc` (32-bit support ke saath)
- `ld`
- QEMU: `qemu-system-i386`

Ubuntu/Debian/WSL install command:

```bash
sudo apt update
sudo apt install nasm gcc-multilib qemu-system-x86 grub-pc-bin xorriso mtools
```

## Build aur run

```bash
make run
```

Ye command QEMU mein BharatOS boot karegi aur screen par ye message dikhega:

```text
BharatOS kernel booted successfully!
```

Sirf image banana ho to:

```bash
make
```

## Project structure

```text
BharatOS/
├── boot/
│   └── boot.asm       # 16-bit bootloader, protected mode entry
├── kernel/
│   ├── kernel.c       # 32-bit kernel entry point
│   └── kernel.ld      # Kernel linker script
├── grub.cfg           # GRUB boot configuration
└── Makefile           # Build and QEMU run commands
```

## Next steps

- Keyboard input handling
- Interrupts aur GDT/IDT setup
- Memory management
- Simple shell
- File system
- GUI/desktop environment

## Note

Ye ek educational/minimal OS foundation hai. Real production-grade OS ke liye drivers, security, networking, filesystem aur hardware compatibility par kaam karna hoga.
