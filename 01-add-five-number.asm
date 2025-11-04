TITLE sumOfFive            ; Add 5 number

.MODEL SMALL               ; Memory model: SMALL: 256 byte

.STACK 100h                ; Stack size in bytes (e.g., 100h = 256 bytes)

.DATA                      ; Data segment
    size DW 5              ; Byte variable
    array DB 1,2,3,4,5     ; Array of 5 

.CODE                      ; Code segment
MAIN PROC                  ; Procedure start
    MOV AX, @DATA          ; Initialize DS
    MOV DS, AX

    MOV CX, size           ; load to CX reg to count
    MOV SI, OFFSET array   ; 
    MOV AX,0 
    
    LOOPS:
        ADD AL, [SI]
        INC SI
    LOOP LOOPS
    

    MOV AH, 4Ch             ; Exit program
    INT 21h
MAIN ENDP                   ; Procedure end

END MAIN                    ; End of program, entry point
