global _start
section .text
_start:
    JMP main
main:
    MOV RAX, 0
    MOV RDI, 0
    MOV RSI, user_key
    MOV RDX, 64
    SYSCALL
compare_key:
    CMP RAX, orig_key_len
    JNE access_denied
    MOV RSI, orig_key
    MOV RDI, user_key
    MOV RCX, orig_key_len
    REPE CMPSB
    JE access_granted
    JNE access_denied
access_granted:
    MOV RAX, 1
    MOV RDI, 1
    MOV RSI, access_granted_mssg
    MOV RDX, access_granted_len
    SYSCALL
    JMP exiting
access_denied:
    MOV RAX, 1
    MOV RDI, 1
    MOV RSI, access_denied_mssg
    MOV RDX, access_denied_len
    SYSCALL
exiting:
    MOV RAX, 60
    MOV RDI, 0
    SYSCALL
section .data
    access_granted_mssg: db "Access Granted", 10
    access_granted_len: equ $ - access_granted_mssg
    access_denied_mssg: db "Access Denied", 10
    access_denied_len: equ $ - access_denied_mssg
    orig_key: db "2435-7654-0987-1234"
    orig_key_len: equ $ - orig_key
section .bss
    user_key: resb 64
