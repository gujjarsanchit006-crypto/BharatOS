/* BharatOS minimal 32-bit kernel entry point */

void print_string(const char *str) {
    volatile unsigned short *vga = (volatile unsigned short *)0xB8000;
    unsigned short color = 0x0F00; /* white on black */

    while (*str) {
        *vga++ = color | (unsigned char)*str++;
    }
}

void kernel_main(void) {
    print_string("BharatOS kernel booted successfully!");

    for (;;) {
        __asm__ volatile("hlt");
    }
}
