# Define o diretório de build
BUILD_DIR=../../build/

# Define o nome do diretório atual
CURRENT_DIR=$(shell basename $(CURDIR))

# Define o compilador de assembly
AS=nasm
# Define as flags de compilação do compilador de assembly
AFLAGS=-f bin -g

# Define os arquivos de backup
BACKUPS=$(shell find . -iname "*.bak")
# Define os arquivos de inclusão
INCLUDES=
# Define os arquivos de origem de assembly
BOOT_ASM_SOURCES := $(shell find './' -type f -name '*.asm')

# Define o target de compilação
TARGETS=$(BUILD_DIR)$(CURRENT_DIR)/boot.bin

# Define as regras de compilação para o Makefile que podem ser chamadas pelo terminal
# all: compila o bootloader
# clean: limpa os arquivos de build
# Exemplo de uso: make all
# Exemplo de uso: make clean
.PHONY: all clean
all: $(TARGETS)

# Compila o bootloader
$(BUILD_DIR)$(CURRENT_DIR)/boot.bin: boot.asm $(INCLUDES)
	mkdir -p $(dir $@)
	$(AS) $(AFLAGS) -o $@ $<
	objdump -DrwC -Mintel,i8086 -b binary -m i386 $@ > $@.dump

# Limpa os arquivos de build
clean:
	rm -f $(TARGETS)