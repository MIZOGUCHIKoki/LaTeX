TARGET = main
OBJS   = main.o

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	ld -m elf_i386 $(OBJS) -o $@

%.o: %.asm
	nasm -f elf32 $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)
