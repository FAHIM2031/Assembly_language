.MODEL SMALL
.STACK 100H
.DATA
    msgPos DB "Number is POSITIVE. BL = $"
    msgNeg DB "Number is NEGATIVE.$"
    msgZero DB "Number is ZERO.$"
    msgEnd DB 13,10,"Program finished.$"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; -------- TEST VALUE -----------
    MOV AL, 5        ; Change this value to test

    ; -------- CHECK NUMBER ----------
    CMP AL, 0
    JG  POSITIVE      ; AL > 0
    JE  ZERO          ; AL = 0
    JL  NEGATIVE      ; AL < 0

POSITIVE:
    MOV BL, 2

    LEA DX, msgPos
    MOV AH, 09H
    INT 21H

    ; Print BL value (2)
    MOV DL, BL
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    JMP END_PROGRAM

ZERO:
    LEA DX, msgZero
    MOV AH, 09H
    INT 21H
    JMP END_PROGRAM

NEGATIVE:
    LEA DX, msgNeg
    MOV AH, 09H
    INT 21H

END_PROGRAM:
    LEA DX, msgEnd
    MOV AH, 09H
    INT 21H

    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN