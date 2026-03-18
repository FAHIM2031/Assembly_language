; Perform A = B - 2*A and display result
; Assembler: MASM
; Run in VS Code

.model small
.stack 100h

.data
    A dw 5
    B dw 18
    msg db "Result A = $"

.code
main proc
    mov ax, @data
    mov ds, ax

    ; AX = A
    mov ax, A
    add ax, ax        ; AX = 2*A

    ; BX = B
    mov bx, B
    sub bx, ax        ; BX = B - 2*A

    mov A, bx         ; Store result in A

    ; Print message
    mov dx, offset msg
    mov ah, 09h
    int 21h

    ; Print number A
    mov ax, A
    call PrintNumber

    ; Exit
    mov ah, 4Ch
    int 21h
main endp

; =========================
; PrintNumber Procedure
; =========================
PrintNumber proc
    mov bx, 10
    xor cx, cx

Convert:
    xor dx, dx
    div bx            ; AX / 10
    push dx           ; remainder
    inc cx
    cmp ax, 0
    jne Convert

Print:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop Print

    ret
PrintNumber endp

end main
