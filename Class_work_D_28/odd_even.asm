.model small
.stack 100h
.data
    msg db "Odd Series: $"
    space db " $"

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Print message
    mov ah, 09h
    lea dx, msg
    int 21h

    mov cx, 5      ; number of terms
    mov bl, 1      ; first odd number (8-bit is enough)

print_loop:
    mov al, bl
    add al, 30h    ; convert 0–9 to ASCII
    mov dl, al
    mov ah, 02h
    int 21h

    ; Print space
    mov dl, ' '
    mov ah, 02h
    int 21h

    add bl, 2      ; next odd number
    loop print_loop

    ; Exit program
    mov ah, 4Ch
    int 21h
main endp
end main
