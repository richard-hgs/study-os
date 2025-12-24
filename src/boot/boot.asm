[BITS 16]

ORG 0x7C00

START:
    ; Limpa os registradores do processador
    ; configura todos os registradores do segmento de dados, de extração e de pilha para 0
    xor ax, ax ;ax = 0
    mov es, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x700 ;Salva no ponteiro de stack um tamanho de stack de 512 bytes
    ; Toda vez que usamos o comando push, o ponteiro de stack é decrementado em 2 bytes
    ; Toda vez que usamos o comando pop, o ponteiro de stack é incrementado em 2 bytes
    ; A stack é uma área de memória que é usada para armazenar temporariamente os valores dos registradores

    mov [boot_disk], dl ; A BIOS do computador salva no registrador dl o número do disco que está sendo usado

    mov si, welcome_msg ; Carrega o ponteiro de string welcome_msg no registrador si
    call print_bios ; Chama a função print_bios para imprimir a string welcome_msg na tela

    jmp $ ; Loop infinito para manter o programa rodando se não fizermos isso o programa termina e o computador reinicia

print_bios:
    pusha ; Salva todos os registradores na stack
    print_loop:
        lodsb ; Carrega o byte atual do registrador si em al
        or al, al  ;set ZF
        jz print_loopEnd ; Se o byte atual for 0, salta para o label print_loopEnd
        mov ah, 0x0E ; Carrega o valor 0x0E no registrador ah
        int 0x10 ; Interrompe o programa e imprime o byte atual na tela
        jmp print_loop ; Salta para o label print_loop

    print_loopEnd:
    popa ; Retorna todos os registradores da stack para o estado anterior
ret ; Retorna para a função print_bios

boot_disk: db 0 ; Define uma variável boot_disk com o valor 0
welcome_msg db "Ola Mundo", 13, 10, 0 ; Define uma variável welcome_msg com a string "Ola Mundo"

; times é uma diretiva do NASM que repete a instrução que vem em seguida.
; db 0 significa "definir byte 0", ou seja, gravar o byte zero (0x00) no arquivo.
; $ refere-se ao endereço atual dentro do arquivo gerado.
; $$ refere-se ao início do arquivo.
; ($-$$) Endereço atual - Início do arquvio = ao tamanho atual do arquivo em bytes.
; Se o nosso arquivo tem 51 bytes então "definir byte 0" (510 - 51) = 459 vezes
; Feito isso teremos (51 bytes código) + (459 byte 0) + (2 bytes de assinatura) = 512 bytes
times 510-($-$$) db 0
db 0x55 ; Primeiro byte da "assinatura" do bootsector
db 0xAA ; Segundo byte da "assinatura" do bootsector