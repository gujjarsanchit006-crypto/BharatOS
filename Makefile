ASM = nasm
CC = gcc
LD = ld

CFLAGS = -m32 -ffreestanding -fno-pic -fno-stack-protector -nostdlib -O2
LDFLAGS = -m elf_i386 -T kernel/kernel.ld -o kernel/kernel.bin

all: os.iso

kernel/kernel.bin: boot/boot.asm kernel/kernel.c kernel/kernel.ld
	$(ASM) -f bin boot/boot.asm -o boot/boot.bin
	$(CC) $(CFLAGS) -c kernel/kernel.c -o kernel/kernel.o
	$(LD) $(LDFLAGS) kernel/kernel.o
	cat boot/boot.bin kernel/kernel.bin > os.img
	truncate -s 1440K os.img

os.iso: kernel/kernel.bin
	mkdir -p isodir/boot/grub
	cp os.img isodir/boot/bharatos.img
	cp grub.cfg isodir/boot/grub/grub.cfg
	grub-mkrescue -o os.iso isodir

run: os.iso
	qemu-system-i386 -cdrom os.iso -m 128M

clean:
	rm -f boot/boot.bin kernel/kernel.o kernel/kernel.bin os.img os.iso
	rm -rf isodir

.PHONY: all run clean
