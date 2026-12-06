global _start

section .text

_start:

MOV RAX,1
MOV RDI,1
MOV RSI,hello
MOV RDX,9
SYSCALL


MOV RAX,60
MOV RDI,11
SYSCALL

section .data

hello:db "hlw world"
