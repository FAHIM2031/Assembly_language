.model small
.stack 100h
.data
    msg   db "Grade: $"
    grade db ?
.code
main proc
    mov ax, @data
    mov ds, ax

    mov al, 10        ; marks (4–9)

    ; -------- Grade Logic --------
    cmp al, 8
    jge GRADE_A

    cmp al, 7
    je GRADE_B

    cmp al, 6
    je GRADE_C

    mov grade, 'D'
    jmp SHOW

GRADE_A:
    mov grade, 'A'
    jmp SHOW

GRADE_B:
    mov grade, 'B'
    jmp SHOW

GRADE_C:
    mov grade, 'C'

SHOW:
    ; print "Grade: "
    lea dx, msg
    mov ah, 09h
    int 21h

    ; print grade letter
    mov dl, grade
    mov ah, 02h
    int 21h

    mov ah, 4Ch
    int 21h
main endp
end main