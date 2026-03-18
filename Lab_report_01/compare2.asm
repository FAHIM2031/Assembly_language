.model small
.stack 100h

.data
    msgO db "Output: O$"
    msgE db "Output: E$"
    msgN db "Output: Invalid$"

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Assume AL contains a character
    mov al, '2'     ; Example input

    cmp al, '1'
    je print_O
    cmp al, '3'
    je print_O

    cmp al, '2'
    je print_E
    cmp al, '4'
    je print_E

    jmp print_N

print_O:
    lea dx, msgO
    mov ah, 09h
    int 21h
    jmp exit

print_E:
    lea dx, msgE
    mov ah, 09h
    int 21h
    jmp exit

print_N:
    lea dx, msgN
    mov ah, 09h
    int 21h

exit:
    mov ah, 4Ch
    int 21h
main endp
end main
