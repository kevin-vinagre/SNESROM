org $018000

init:
;=============FORMAT CGRAM

SEP #$20 ;A=8bits
LDX #$0000

inicio_loop:
    TXA ; A=X
    STA $2121

    LDA #$00
    STA $2122
    STA $2122

    INX
    CPX #$0100
    BNE inicio_loop

RTL