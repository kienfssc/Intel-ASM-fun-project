TITLE fibonacci

.MODEL SMALL

.STACK 100h

.DATA
    nthNumber DW 10
    n1 DW 1
    n2 DW 1
    result DW 1

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV CX, nthNumber
    
    MOV BX, 0
    
    CMP CX, 3
    JB GOOD_CASE
    
    LOOPS:
        DEC CX
        CMP CX, 3
        JB EUREKA
        
        TEST BX, 1
        JZ SECOND_PARR
        
            MOV DX, n1
            ADD DX, n2
            MOV n1, DX
            JMP INC_BX_1
        
        SECOND_PARR:
            MOV DX, n1
            ADD DX, n2
            MOV n2, DX
            JMP INC_BX_1
        
        INC_BX_1:
            INC BX
         
    JMP LOOPS
    
    EUREKA:
    MOV DX, n1
    ADD DX, n2
    MOV result, DX
    JMP ENDFIB
    
    GOOD_CASE:
    MOV result, 1
    
    ENDFIB:     ; -> result ready here
    
    MOV AH, 4Ch
    INT 21h
MAIN ENDP

END MAIN
