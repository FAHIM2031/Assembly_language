.model small
.stack 100h

.data
    msg db "First character in sequence: $"

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Assume AL and BL already contain characters
    mov al, 'D'     ; Example value
    mov bl, 'B'     ; Example value

    cmp al, bl
    jbe show_al     ; if AL <= BL → show AL
    jmp show_bl     ; else show BL

show_al:
    lea dx, msg
    mov ah, 09h
    int 21h

    mov dl, al
    mov ah, 02h
    int 21h
    jmp exit

show_bl:
    lea dx, msg
    mov ah, 09h
    int 21h

    mov dl, bl
    mov ah, 02h
    int 21h

exit:
    mov ah, 4Ch
    int 21h
main endp
end main
