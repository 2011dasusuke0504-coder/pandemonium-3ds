TARGET := pandemonium3ds
CC := $(DEVKITARM)/bin/arm-none-eabi-gcc
CFLAGS := -g -Wall -O2 -mword-relocations -ffunction-sections \
          -march=armv6k -mtune=mpcore -mfloat-abi=hard -mtp=soft \
          -D__3DS__ -I$(DEVKITPRO)/libctru/include
LDFLAGS := -specs=3dsx.specs -march=armv6k -mtune=mpcore -mfloat-abi=hard -mtp=soft \
           -L$(DEVKITPRO)/libctru/lib
LIBS := -lctru
TOOLS := $(DEVKITPRO)/tools/bin

.PHONY: all clean
all: $(TARGET).3dsx

main.o: source/main.c
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET).elf: main.o
	$(CC) $(LDFLAGS) $< $(LIBS) -o $@

$(TARGET).3dsx: $(TARGET).elf
	$(TOOLS)/3dsxtool $< $@

clean:
	rm -f main.o $(TARGET).elf $(TARGET).3dsx
