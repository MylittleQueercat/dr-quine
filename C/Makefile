CC := clang
CFLAGS := -Wall -Wextra -Werror
PROGRAMS := Colleen Grace Sully
OBJECTS := $(PROGRAMS:=.o)

.SUFFIXES:
.SECONDARY: $(OBJECTS)
.PHONY: all clean fclean re

all: $(PROGRAMS)

%: %.o
	$(CC) $(CFLAGS) $< -o $@

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJECTS)

fclean: clean
	rm -f $(PROGRAMS) tmp_Colleen Grace_kid.c Sully_[0-9].c Sully_[0-9]

re: fclean all
