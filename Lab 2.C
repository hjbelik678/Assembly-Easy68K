*-----------------------------------------------------------
* Title      :Lab 3.C
* Written by :Henry Belik
* Date       :2/19/2026
* Description:
*-----------------------------------------------------------
    ORG    $00260E
START:
    MOVE.B 3(A6),D3
    MOVE.W 4(A4),6(A6)
    MOVE.L (A6)+,D5
    MOVE.W (A4)+,$002522
    MOVE.B $00252E,-(A4)
    LEA.L  $00252A,A3
    MOVE.W (A3),D6


    SIMHALT             ; halt simulator

* Put variables and constants here

    END    START        ; last line of source
