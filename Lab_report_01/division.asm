.model small
.stack 100h

.data
    msg1 db "Enter dividend: $"
    msg2 db 13,10,"Enter divisor: $"
    msg3 db 13,10,"Quotient = $"

    num1 db ?
    num2 db ?
    result db ?

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Input dividend
    lea dx, msg1
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    sub al, 30h
    mov num1, al

    ; Input divisor
    lea dx, msg2
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    sub al, 30h
    mov num2, al

    ; Division
    mov al, num1
    mov ah, 00h
    div num2        ; AL / num2 → AL = quotient
    mov result, al

    ; Display result
    lea dx, msg3
    mov ah, 09h
    int 21h

    mov al, result
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h

    mov ah, 4Ch
    int 21h
main endp
end main
