.MODEL SMALL
.STACK 100H
.DATA
    msg1 DB "Number is LESS THAN 6. BX = $"
    msg2 DB "Number is BETWEEN 6 AND 8. BX = $"
    msg3 DB "Number is GREATER THAN 8. BX = $"
    msgEnd DB 13,10,"Program finished.$"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; -------- TEST VALUE ----------
    MOV AX, 10        ; Change this value to test

    ; -------- RANGE CHECK ----------
    CMP AX, 6
    JL  LESS_THAN_6      ; AX < 6  → BX = 1

    CMP AX, 8
    JLE BETWEEN_6_8      ; 6 ≤ AX ≤ 8 → BX = 2

    JMP GREATER_THAN_8   ; AX > 8 → BX = 3

LESS_THAN_6:
    MOV BX, 1
    LEA DX, msg1
    MOV AH, 09H
    INT 21H
    JMP DISPLAY_RESULT

BETWEEN_6_8:
    MOV BX, 2
    LEA DX, msg2
    MOV AH, 09H
    INT 21H
    JMP DISPLAY_RESULT

GREATER_THAN_8:
    MOV BX, 3
    LEA DX, msg3
    MOV AH, 09H
    INT 21H

DISPLAY_RESULT:
    ; Print BX value
    MOV DL, BL
    ADD DL, '0'
    MOV AH, 02H
    INT 21H

    ; Ending message
    LEA DX, msgEnd
    MOV AH, 09H
    INT 21H

    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN