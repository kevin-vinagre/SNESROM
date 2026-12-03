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

;=== Format VRAM

LDX #$0000
LDY #$0000
LDA #$80
STA $2115

STX $2116

format_loop_vram:
    STY $2118
    INX
    CPX #$8000
    BNE inicio_loop_vram

;=== Format OAM

LDX #$0000
LDA #$00

STX $2102

format_loop_oam:
    STA $2104
    STA $2104
    INX
    CPX #$0110
    BNE inicio_loop_oam

RTL