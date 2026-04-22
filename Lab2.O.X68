*-----------------------------------------------------------
* Title      : Lab 2.O
* Written by : Henry Belik
* Date       : 2/27/2026
* Description: Reverse ASCII vector using PC-relative addressing
*-----------------------------------------------------------

        ORG     $004AC4

VECTOR: DC.B    'A','B','C','D','E','F','G','H','I','J'

        ORG     $004ACE

START:
        LEA     VECTOR(PC),A0     ; pointer to start of vector
        LEA     VECTOR+9(PC),A1   ; pointer to end of vector
        MOVEQ   #4,D0             ; loop counter (5 swaps)

LOOP:
        MOVE.B  (A0),D1           ; get first element
        MOVE.B  (A1),D2           ; get last element

        MOVE.B  D2,(A0)           ; swap
        MOVE.B  D1,(A1)

        ADDQ.L  #1,A0             ; move forward
        SUBQ.L  #1,A1             ; move backward

        DBRA    D0,LOOP           ; repeat loop

        SIMHALT                   ; stop program

        END     START
*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
