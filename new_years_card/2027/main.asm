section .rodata
    msg     db "Happy New Year 2027", 10    ; 20 bytes（改行込み）
    msg_len equ $ - msg

section .text
global _start

_start:
    ; ① .rodata の文字列を出力
    mov eax, 4                      ; sys_write
    mov ebx, 1                      ; stdout
    mov ecx, msg                    ; 文字列の先頭アドレス
    mov edx, msg_len                ; 20
    int 0x80

    ; ② プロセスを正常終了
    mov eax, 1                      ; sys_exit (32-bit)
    xor ebx, ebx                    ; 終了コード 0
    int 0x80
