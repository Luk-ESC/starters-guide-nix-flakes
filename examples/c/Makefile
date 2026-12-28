CC ?= cc
CFLAGS ?= -std=c17 -Wall -Wextra -Wpedantic -O2
PREFIX ?= /usr/local

.PHONY: all run clean install

all: hello-nix

hello-nix: main.c
	$(CC) $(CFLAGS) -o $@ $<

run: hello-nix
	./hello-nix

install: hello-nix
	install -Dm755 hello-nix "$(PREFIX)/bin/hello-nix"

clean:
	rm -f hello-nix
