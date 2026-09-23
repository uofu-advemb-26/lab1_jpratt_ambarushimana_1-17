PICO_TOOLCHAIN_PATH?=/Applications/ArmGNUToolchain/15.2.rel1/arm-none-eabi
  CPP=$(PICO_TOOLCHAIN_PATH)/bin/arm-none-eabi-cpp

hello.txt:
	echo "hello world!" > hello.txt

main.i: main.c
	$(CPP) main.c > main.i

clean:
	rm -f main.i hello.txt

.PHONY: clean