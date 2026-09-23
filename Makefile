all: firmware.elf

PICO_TOOLCHAIN_PATH?=/Applications/ArmGNUToolchain/15.2.rel1/arm-none-eabi
CPP=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-cpp
CC=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-gcc
AS=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-as

hello.txt:
	echo "hello world!" > hello.txt

# Cleaning up generated files
clean:
	rm -f *.i *.s *.o hello.txt firmware.elf

.PHONY: all clean

# Compile commands
%.s: %.i
	$(CC) -S $<
        
%.i: %.c
	$(CPP) $< > $@

%.o: %.s
	$(AS) $< -o $@

# Linker commands
LD=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-ld
SRC=main.c second.c
OBJS=$(patsubst %.c,%.o,$(SRC))

firmware.elf: $(OBJS)
    $(LD) -o $@ $^