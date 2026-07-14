AS := nasm
ASFLAGS := -f elf64
CC := gcc
LDFLAGS := -nostartfiles -no-pie
PROGRAMS := Colleen Grace Sully
OBJECTS := $(PROGRAMS:=.o)

.SUFFIXES:
.SECONDARY: $(OBJECTS)
.PHONY: all clean fclean re

all: $(PROGRAMS)

%: %.o
	$(CC) $(LDFLAGS) $< -o $@

%.o: %.s
	$(AS) $(ASFLAGS) $< -o $@

clean:
	rm -f $(OBJECTS) Sully_[0-9].o

fclean: clean
	rm -f $(PROGRAMS) tmp_Colleen Grace_kid.s Sully_[0-9].s Sully_[0-9]

re: fclean all
