ASM = nasm
CC = zig c++
LD = zig c++

ASMFLAGS = -f elf32
CFLAGS = -target x86-freestanding-none -ffreestanding -fno-exceptions -fno-rtti -Wall -Wextra -nostdlib -I.
LDFLAGS = -target x86-freestanding-none -T linker.ld -nostdlib -ffreestanding -Wl,-e,start

all: kernel.bin

boot.o: boot.asm
	$(ASM) $(ASMFLAGS) $< -o $@

kernel.o: kernel.cpp terminal.h vga.h
	$(CC) $(CFLAGS) -c kernel.cpp -o kernel.o

terminal.o: terminal.cpp terminal.h vga.h
	$(CC) $(CFLAGS) -c terminal.cpp -o terminal.o

kernel.bin: boot.o kernel.o terminal.o
	$(LD) $(LDFLAGS) -o kernel.bin boot.o kernel.o terminal.o

run: all
	qemu-system-i386 -kernel kernel.bin

clean:
	rm -f *.o *.bin