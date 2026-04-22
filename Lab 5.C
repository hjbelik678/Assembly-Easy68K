*----------------------------------------------------------- 
* Title      : Lab 5.C 
* Written by : Henry Belik 
* Date       : 2026 
* Description: Pointer and linked list manipulation 
*----------------------------------------------------------- 
 
        ORG     $1000 
 
START: 
        LEA     $0074A8, A6     ; A6 -> e1 
        MOVE.L  4(A6), A1       ; A1 -> e2 
        MOVE.L  4(A1), A2       ; A2 -> e3 
 
        MOVE.L  A2, 4(A5)       ; new node -> e3 
        MOVE.L  A5, 4(A1)       ; e2 -> new node 
 
        SIMHALT 
 
        END     START