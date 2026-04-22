*-----------------------------------------------------------
* Title      : Lab 1.O
* Written by : Henry Belik
* Date       :2/12/2026
* Description: Copy name and SSN using multiple addressing modes
*-----------------------------------------------------------

        ORG $2000
NAME:   DC.B 'Henry Belik'

        ORG $2050
SSN:    DC.B '167-30-0048'

        ORG $1000        ; code starts here
START:

* Load source and destination addresses
        LEA NAME,A2
        LEA $2100,A1

* Address register direct (An)
        MOVEA.L A1,A5

* Copy name using (An)+ and (An)
        MOVE.B (A2)+,(A1)+
        MOVE.B (A2)+,(A1)+
        MOVE.B (A2)+,(A1)+
        MOVE.B (A2)+,(A1)+
        MOVE.B (A2)+,(A1)+
        MOVE.B (A2)+,(A1)+
        MOVE.B (A2)+,(A1)+
        MOVE.B (A2)+,(A1)+
        MOVE.B (A2)+,(A1)+
        MOVE.B (A2),(A1)+

* Demonstrate predecrement -(An)
        MOVE.B -(A1),(A1)+

* Now copy SSN
        LEA SSN,A4
        LEA $2160,A3

* Displacement addressing d(An)
        MOVE.B 0(A4),(A3)+
        MOVE.B 1(A4),(A3)+
        MOVE.B 2(A4),(A3)+
        MOVE.B 3(A4),(A3)+
        MOVE.B 4(A4),(A3)+
        MOVE.B 5(A4),(A3)+
        MOVE.B 6(A4),(A3)+
        MOVE.B 7(A4),(A3)+
        MOVE.B 8(A4),(A3)+
        MOVE.B 9(A4),(A3)+
        MOVE.B 10(A4),(A3)+

        SIMHALT
        END START

*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
