*-----------------------------------------------------------
* Title      :Matrix multiplication
* Written by :Henry Belik
* Date       :April 2026
* Description:
*-----------------------------------------------------------
ORG $1000
START:
    LEA   MATRIX_A, A0
    LEA   MATRIX_B, A1
    LEA   MATRIX_C, A2

    ; C[0][0] = (2*1) + (1*4) + (3*3) = 15
    MOVE.W (A0), D0      ; A[0][0] * B[0][0]
    MULS.W (A1), D0
    MOVE.W 2(A0), D1     ; A[0][1] * B[1][0]
    MULS.W 6(A1), D1
    ADD.W  D1, D0
    MOVE.W 4(A0), D1     ; A[0][2] * B[2][0]
    MULS.W 12(A1), D1
    ADD.W  D1, D0
    MOVE.W D0, (A2)+

    ; C[0][1] = (2*2) + (1*1) + (3*2) = 11
    MOVE.W (A0), D0      ; A[0][0] * B[0][1]
    MULS.W 2(A1), D0
    MOVE.W 2(A0), D1     ; A[0][1] * B[1][1]
    MULS.W 8(A1), D1
    ADD.W  D1, D0
    MOVE.W 4(A0), D1     ; A[0][2] * B[2][1]
    MULS.W 14(A1), D1
    ADD.W  D1, D0
    MOVE.W D0, (A2)+

    ; C[0][2] = (2*0) + (1*2) + (3*1) = 5
    MOVE.W (A0), D0
    MULS.W 4(A1), D0
    MOVE.W 2(A0), D1
    MULS.W 10(A1), D1
    ADD.W  D1, D0
    MOVE.W 4(A0), D1
    MULS.W 16(A1), D1
    ADD.W  D1, D0
    MOVE.W D0, (A2)+

    ; C[1][0] = (3*1) + (4*4) + (1*3) = 22
    MOVE.W 6(A0), D0
    MULS.W (A1), D0
    MOVE.W 8(A0), D1
    MULS.W 6(A1), D1
    ADD.W  D1, D0
    MOVE.W 10(A0), D1
    MULS.W 12(A1), D1
    ADD.W  D1, D0
    MOVE.W D0, (A2)+

    ; C[1][1] = (3*2) + (4*1) + (1*2) = 12
    MOVE.W 6(A0), D0
    MULS.W 2(A1), D0
    MOVE.W 8(A0), D1
    MULS.W 8(A1), D1
    ADD.W  D1, D0
    MOVE.W 10(A0), D1
    MULS.W 14(A1), D1
    ADD.W  D1, D0
    MOVE.W D0, (A2)+

    ; C[1][2] = (3*0) + (4*2) + (1*1) = 9
    MOVE.W 6(A0), D0
    MULS.W 4(A1), D0
    MOVE.W 8(A0), D1
    MULS.W 10(A1), D1
    ADD.W  D1, D0
    MOVE.W 10(A0), D1
    MULS.W 16(A1), D1
    ADD.W  D1, D0
    MOVE.W D0, (A2)+

    ; C[2][0] = (5*1) + (2*4) + (3*3) = 22
    MOVE.W 12(A0), D0
    MULS.W (A1), D0
    MOVE.W 14(A0), D1
    MULS.W 6(A1), D1
    ADD.W  D1, D0
    MOVE.W 16(A0), D1
    MULS.W 12(A1), D1
    ADD.W  D1, D0
    MOVE.W D0, (A2)+

    ; C[2][1] = (5*2) + (2*1) + (3*2) = 18
    MOVE.W 12(A0), D0
    MULS.W 2(A1), D0
    MOVE.W 14(A0), D1
    MULS.W 8(A1), D1
    ADD.W  D1, D0
    MOVE.W 16(A0), D1
    MULS.W 14(A1), D1
    ADD.W  D1, D0
    MOVE.W D0, (A2)+

    ; C[2][2] = (5*0) + (2*2) + (3*1) = 7
    MOVE.W 12(A0), D0
    MULS.W 4(A1), D0
    MOVE.W 14(A0), D1
    MULS.W 10(A1), D1
    ADD.W  D1, D0
    MOVE.W 16(A0), D1
    MULS.W 16(A1), D1
    ADD.W  D1, D0
    MOVE.W D0, (A2)+

    SIMHALT             ; Stop execution [cite: 75]

    ORG $2000
MATRIX_A: DC.W 2, 1, 3, 3, 4, 1, 5, 2, 3
MATRIX_B: DC.W 1, 2, 0, 4, 1, 2, 3, 2, 1
MATRIX_C: DS.W 9
    END START
*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
