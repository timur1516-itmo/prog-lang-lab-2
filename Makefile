all: build

INCLUDE_DIR = ./include/
SRC_DIR = ./src/
BUILD_DIR = ./build/
IO_LIB_PATH = ./assignment-1-io-library/

PYTHON = python3
TEST_FILE = test.py

PROG_NAME = programm

ASM = nasm
ASM_FLAGS = -I $(INCLUDE_DIR) -f elf64 -o

lib.o: $(IO_LIB_PATH)lib.asm
	$(ASM) $< $(ASM_FLAGS) $(BUILD_DIR)lib.o

dict.o: $(SRC_DIR)dict.asm
	$(ASM) $< $(ASM_FLAGS) $(BUILD_DIR)dict.o

main.o: $(SRC_DIR)main.asm lib.o dict.o $(INCLUDE_DIR)*.inc
	$(ASM) $< $(ASM_FLAGS) $(BUILD_DIR)main.o

build_dir:
	mkdir -p $(BUILD_DIR)

update:
	git submodule update --init --recursive

build: update build_dir main.o
	ld -o $(PROG_NAME) $(BUILD_DIR)*.o

clean:
	rm -f $(PROG_NAME)
	rm -rf $(BUILD_DIR)

test: build
	$(PYTHON) $(TEST_FILE)

rebuild: clean build

.PHONY: build_dir update clean test rebuild 
