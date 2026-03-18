.model small
.stack 100h
.data
    num1 db 5
    num2 db 9

    msg1 db "Before Swap: $"
    msg2 db 0Dh,0Ah,"After Swap: $"
    space db " $"
.code
main proc
    mov ax, @data
    mov ds, ax

    ; Print "Before Swap:"
    lea dx, msg1
    mov ah, 09h
    int 21h

    ; Print num1
    mov dl, num1
    add dl, '0'
    mov ah, 02h
    int 21h

    ; Space
    lea dx, space
    mov ah, 09h
    int 21h

    ; Print num2
    mov dl, num2
    add dl, '0'
    mov ah, 02h
    int 21h

    ; -------- Swap using XCHG --------
    mov al, num1
    mov bl, num2
    xchg al, bl
    mov num1, al
    mov num2, bl

    ; Print "After Swap:"
    lea dx, msg2
    mov ah, 09h
    int 21h

    ; Print swapped num1
    mov dl, num1
    add dl, '0'
    mov ah, 02h
    int 21h

    ; Space
    lea dx, space
    mov ah, 09h
    int 21h

    ; Print swapped num2
    mov dl, num2
    add dl, '0'
    mov ah, 02h
    int 21h

    mov ah, 4ch
    int 21h
main endp
end main