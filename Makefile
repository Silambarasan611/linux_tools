CC = gcc

DEBUG_FLAGS = -g
RELEASE_FLAGS = -O2

MODE ?= DEBUG

ifeq ($(MODE),DEBUG)
CFLAGS = $(DEBUG_FLAGS) -Iinclude
else
CFLAGS = $(RELEASE_FLAGS) -Iinclude
endif

SRC = $(wildcard src/*.c)

OBJ = $(patsubst src/%.c,build/%.o,$(SRC))

COMMON_OBJ = $(filter-out build/myls.o build/mycat.o build/mycp.o,$(OBJ))

DEPS = $(OBJ:.o=.d)

all: bin/myls bin/mycat bin/mycp

build/%.o: src/%.c
	$(CC) $(CFLAGS) -MMD -c $< -o $@

bin/myls: build/myls.o build/utils.o
	$(CC) $^ -o $@

bin/mycat: build/mycat.o build/utils.o
	$(CC) $^ -o $@

bin/mycp: build/mycp.o build/utils.o
	$(CC) $^ -o $@

debug:
	$(MAKE) MODE=DEBUG

release:
	$(MAKE) MODE=RELEASE

install:
	mkdir -p bin/installed
	cp bin/myls bin/mycat bin/mycp bin/installed/

uninstall:
	rm -rf bin/installed

package:
	tar --exclude=linux_tools.tar.gz -czf linux_tools.tar.gz .

clean:
	rm -rf build/*.o build/*.d bin/myls bin/mycat bin/mycp linux_tools.tar.gz

-include $(DEPS)

.PHONY: all clean debug release install uninstall package
