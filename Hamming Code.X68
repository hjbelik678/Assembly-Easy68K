*----------------------------------------------------------- 
* Title : Lab 4.0 – Hamming Code 
* Written by : Henry Belik 
*----------------------------------------------------------- 

       ORG    $00260E 

START: 
*----------------------------------------------------------- 
* ENCODING SECTION ($002400 -> D1) 
*----------------------------------------------------------- 

       MOVE.B  $002400,D2        * Get 'xxxxabcd' 
       ANDI.B  #$0F,D2           * Isolate 'abcd' 

* Map 'abcd' bits to their 7-bit positions 
* bit 7, 6, 5, and 3 
       CLR.L   D1 

       BTST    #3,D2             * Test 'a' 
       BEQ.S   SK_A 
       BSET    #7,D1 
SK_A: 
       BTST    #2,D2             * Test 'b' 
       BEQ.S   SK_B 
       BSET    #6,D1 
SK_B: 
       BTST    #1,D2             * Test 'c' 
       BEQ.S   SK_C 
       BSET    #5,D1 
SK_C: 
       BTST    #0,D2             * Test 'd' 
       BEQ.S   SK_D 
       BSET    #3,D1 
SK_D: 

* Compute Check Bit r using parity logic 
* r = even parity for bits 7,6,5 (a,b,c) 

       MOVE.B  #0,D3             * Temp for r calculation 

       BTST    #7,D1 
       BEQ.S   R1 
       ADDQ.B  #1,D3 
R1: 
       BTST    #6,D1 
       BEQ.S   R2 
       ADDQ.B  #1,D3 
R2: 
       BTST    #5,D1 
       BEQ.S   R_FIN 
       ADDQ.B  #1,D3 
R_FIN: 
       ANDI.B  #1,D3             * Even parity check 
       BEQ.S   SK_R 
       BSET    #4,D1             * Set r (bit 4) 
SK_R: 

*----------------------------------------------------------- 
* DECODING SECTION ($002500 -> D0) 
*----------------------------------------------------------- 

       MOVE.B  $002500,D2        * Get received byte 
       CLR.L   D0                * D0 will hold 'rst' 

* Evaluate r (Check bits 7,6,5,4) 

       MOVE.B  D2,D3 
       ANDI.B  #%11110000,D3     * Mask for r 

* Parity check for D3 
       MOVE.B  #0,D4 

CHK_R: 
       TST.B   D3 
       BEQ.S   SET_R 
       LSR.B   #1,D3 
       BCC.S   CHK_R 
       ADDQ.B  #1,D4 
       BRA.S   CHK_R 

SET_R: 
       ANDI.B  #1,D4 
       BEQ.S   DO_S 
       BSET    #2,D0             * Set 'r' in D0 if parity is odd 

DO_S: 
* Evaluate s (Check bits 7,6,3,2) 

       SIMHALT 
       END    START
*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
