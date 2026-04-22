*-----------------------------------------------------------
* Title      : Lab 1C
* Written by : Henry Belik
* Date       : 2/1/2026
* Description: prewritten program that selects characters from memory to spell out a phrase.
*-----------------------------------------------------------
    ORG $2000
    DC.L 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'

    ORG $2020
    DC.L 'abcdefghijklmnopqrstuvwxyz'

    ORG $2040
    DC.W '0123456789'   

START:                  ; first instruction of program

    LEA.L $002000,A2 ; Load effective address $2000 into address register A2
    LEA.L $002020,A3 ; Load effective address $2020 into address register A3
    LEA.L $002040,A4 ; Load effective address $2040 into address register A4
    LEA.L $002200,A1 ; Load effective address $2200 into address register A1
    
    MOVE.B $002016,(A1)+ ; Move byte from address $2016 to address in A1, then increment A1
    MOVE.B $002024,(A1)+ ; Move byte from address $2024 to address in A1, then increment A1
    MOVE.B $00202B,(A1)+ ; Move byte from address $202B to address in A1, then increment A1
    MOVE.B $002022,(A1)+ ; Move byte from address $2022 to address in A1, then increment A1
    MOVE.B $00202E,(A1)+ ; Move byte from address $202E to address in A1, then increment A1
    MOVE.B $00202C,(A1)+ ; Move byte from address $202C to address in A1, then increment A1
    MOVE.B $002024,(A1)+ ; Move byte from address $2024 to address in A1, then increment A1 
    MOVE.B #32,(A1)+ ; Move byte value 32 (space character) to address in A1, then increment A1
    MOVE.B 19(A3) ,(A1)+ ; Move byte from address $2033 (A3 + 19) to address in A1, then increment A1
    MOVE.B 14(A3) ,(A1)+ ; Move byte from address $202E (A3 + 14) to address in A1, then increment A1
    MOVE.B #32,(A1)+ ; Move byte value 32 (space character) to address in A1, then increment A1
    MOVE.B 2(A2) ,(A1)+ ; Move byte from address $2002 (A2 + 2) to address in A1, then increment A1
    MOVE.B 18(A2) ,(A1)+ ; Move byte from address $2012 (A2 + 18) to address in A1, then increment A1
    MOVE.B 2(A2) ,(A1)+ ; Move byte from address $2002 (A2 + 2) to address in A1, then increment A1
    MOVE.B 8(A2) ,(A1)+ ; Move byte from address $2008 (A2 + 8) to address in A1, then increment A1
    MOVE.B #32,(A1)+ ; Move byte value 32 (space character) to address in A1, then increment A1
    MOVE.B 3(A4) ,(A1)+ ; Move byte from address $2043 (A4 + 3) to address in A1, then increment A1
    MOVE.B 2(A4) ,(A1)+ ; Move byte from address $2042 (A4 + 2) to address in A1, then increment A1
    MOVE.B (A4) ,(A1)+ ; Move byte from address $2040 (A4) to address in A1, then increment A1
    MOVE.B #33,(A1)+ ; Move byte value 33 ('!') to address in A1, then increment A1
    MOVE.B #33,(A1)+ ; Move byte value 33 ('!') to address in A1, then increment A1
    MOVE.B #33,(A1)+ ; Move byte value 33 ('!') to address in A1, then increment A1
    MOVE.B #32,(A1)+ ; Move byte value 32 (space character) to address in A1, then increment A1

    SIMHALT             ; halt simulator

* Put variables and constants here

    END    START        ; last line of source

*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
