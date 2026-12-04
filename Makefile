CC ?= cc
CFLAGS ?= -std=c11 -Wall -Wextra -Wpedantic -O2

.PHONY: all clean test

all: basicm6502

basicm6502: src/main.c src/basic.c src/basic.h
	$(CC) $(CFLAGS) src/main.c src/basic.c -lm -o basicm6502

clean:
	rm -f basicm6502

test: basicm6502
	printf '10 PRINT "HELLO"\n20 END\nRUN\nBYE\n' | ./basicm6502
