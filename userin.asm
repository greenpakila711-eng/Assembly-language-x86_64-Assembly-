global _start

section .text
_start:

MOV RAX,1
MOV RDI,1
MOV RSI,name
MOV RDX,len_name
SYSCALL

MOV RAX,0
MOV RDI,0
MOV RSI,input
MOV RDX,100
SYSCALL
MOV RBX,RAX

MOV RAX,1
MOV RDI,1
MOV RSI,hello
MOV RDX,len_hlw
SYSCALL


MOV RAX,1
MOV RDI,1
MOV RSI,input
MOV RDX,RBX
SYSCALL

MOV RAX,60
MOV RDI,22
SYSCALL

section .data

name:db "Enter your name= "
len_name:equ $ - name
hello:db "Hellow"
len_hlw:equ $ - hello

section .bss
input:resb 100
