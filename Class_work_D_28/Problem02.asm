.MODEL SMALL
.STACK 100H
.DATA
    msgEven DB "Number is EVEN. BX = $"
    msgOdd  DB "Number is ODD. BX = $"
    msgEnd  DB 13,10,"Program finished.$"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; -------- TEST VALUE ----------
    MOV AX, 8        ; Change this number to test

    ; -------- CHECK EVEN OR ODD ----------
    TEST AX, 1       ; Check last bit
    JZ  EVEN         ; If zero → even
    JNZ ODD          ; If not zero → odd

EVEN:
    MOV BX, 2
    LEA DX, msgEven
    MOV AH, 09H
    INT 21H
    JMP DISPLAY_RESULT

ODD:
    MOV BX, 4
    LEA DX, msgOdd
    MOV AH, 09H
    INT 21H

DISPLAY_RESULT:
    ; Print BX value (2 or 4)
    MOV DL, BL       ; BL contains lower byte of BX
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