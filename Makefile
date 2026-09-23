PICO_TOOLCHAIN_PATH?=/Applications/ArmGNUToolchain/15.2.rel1/arm-none-eabi
  CPP=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-cpp

hello.txt:
	echo "hello world!" > hello.txt

clean:
	rm -f main.i hello.txt

.PHONY: clean

CC=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-gcc
AS=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-as

%.s: %.i
	$(CC) -S $<
        
%.i: %.c
	$(CPP) $< > $@

%.o: %.s
	$(AS) $< -o $@