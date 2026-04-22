*-----------------------------------------------------------
* Title      :Convolution
* Written by :Henry Belik
* Date       :2026
* Description:
*-----------------------------------------------------------
ORG    $1000
START:
    LEA     IMAGE, A0        
    LEA     KERNEL, A1       
    LEA     RESULT, A2       

    MOVE.W  (A0), D0         
    MULS.W  (A1), D0         
    MOVE.W  2(A0), D1        
    MULS.W  2(A1), D1        
    ADD.W   D1, D0
    MOVE.W  6(A0), D1        
    MULS.W  4(A1), D1        
    ADD.W   D1, D0
    MOVE.W  8(A0), D1        
    MULS.W  6(A1), D1        
    ADD.W   D1, D0
    MOVE.W  D0, (A2)+        

    MOVE.W  2(A0), D0        
    MULS.W  (A1), D0
    MOVE.W  4(A0), D1        
    MULS.W  2(A1), D1
    ADD.W   D1, D0
    MOVE.W  8(A0), D1        
    MULS.W  4(A1), D1
    ADD.W   D1, D0
    MOVE.W  10(A0), D1       
    MULS.W  6(A1), D1
    ADD.W   D1, D0
    MOVE.W  D0, (A2)+        

    MOVE.W  6(A0), D0        
    MULS.W  (A1), D0
    MOVE.W  8(A0), D1        
    MULS.W  2(A1), D1
    ADD.W   D1, D0
    MOVE.W  12(A0), D1       
    MULS.W  4(A1), D1
    ADD.W   D1, D0
    MOVE.W  14(A0), D1       
    MULS.W  6(A1), D1
    ADD.W   D1, D0
    MOVE.W  D0, (A2)+        

    MOVE.W  8(A0), D0        
    MULS.W  (A1), D0
    MOVE.W  10(A0), D1       
    MULS.W  2(A1), D1
    ADD.W   D1, D0
    MOVE.W  14(A0), D1       
    MULS.W  4(A1), D1
    ADD.W   D1, D0
    MOVE.W  16(A0), D1       
    MULS.W  6(A1), D1
    ADD.W   D1, D0
    MOVE.W  D0, (A2)+        

    SIMHALT

    ORG    $2000
IMAGE:   DC.W    1, 2, 3, 4, 5, 6, 7, 8, 9
KERNEL:  DC.W    -1, -2, 0, 1
RESULT:  DS.W    4

    END    START

*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
