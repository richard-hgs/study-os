# Define o diretório de build
BUILD_DIR=../build/

# Define o compilador de assembly
AS=nasm
# Define as flags de compilação do compilador de assembly
AFLAGS=-f bin

# Define o diretório dos arquivos de origem usados no compilador
SRCDIR=.

# Define o diretório do projeto
PROJECT_DIR=$(shell pwd)
# Define o nome do projeto
PROJECT_NAME=$(shell basename $(PROJECT_DIR))
# Define a versão do projeto
PROJECT_VERSION=1.0

# Define as regras de compilação para o Makefile que podem ser chamadas pelo terminal
# all: compila o bootloader
# run: executa o bootloader
# clean: limpa os arquivos de build
# Exemplo de uso: make all
# Exemplo de uso: make run
# Exemplo de uso: make clean
.PHONY: all run clean
# Compila o bootloader
all:
	cd $(SRCDIR)/boot && $(MAKE)

# Executa o bootloader
run:
	qemu-system-i386 -drive format=raw,file=$(BUILD_DIR)boot/boot.bin

# Limpa os arquivos de build
clean:
	rm -f $(TARGETS)
	cd $(SRCDIR)/boot && $(MAKE) clean