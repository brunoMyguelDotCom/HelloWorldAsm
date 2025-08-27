; RODAR EM TERMINAL LINUX

; Compilar (64bits / 32bits)
;   nasm -f elf64 nome.asm - recomendado // nasm -f elf32 nome.asm

; Linkeditar (junta com as bibliotecas do sistema operacional e transforma em executavel)
;   (64bits / 32bits)
;   ld -s -o nome nome.o - recomendado // ld -m elf_i386 -s -o hello hello.o

; Executar
;   ./nome

; ----------------------------------

; contantes / funcoes:
section .data 
    msg db 'Hello World!', 0xA ; msg - funcao, db - declara que tem tamanho, '' - string normal, 0xA - corresponde a quebra de linha em ascii, e a 10 em hex - total = funcao msg tem tamanho 'mensagem'
    tam equ $- msg ; tam - define tamanho de saida da funcao, equ - igual a..., $- - aponta para algo - total = tamanho de saida 'e igual ao tamanho de (msg)
    
section .text ; onde comeca o programa
global _start

_start: 
    ; os dois registradores eax e ebx sempre recebem valores juntos 
    MOV eax, 0x4
    MOV ebx, 0x1
    MOV ecx, msg
    MOV edx, tam
    int 0x80 ; processa bloco superior de comandos

    ; sintax = destino, origem
    MOV eax, 0x1 ; Finalizacao
    MOV ebx, 0x0 ; return 0
    int 0x80 ; processa bloco superior de comandos