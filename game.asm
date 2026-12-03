org $008000

!health = $0000

irq:
    RTI
nmi:
    RTI
reset:
;============== init

    SEI
    CLC
    XCE
    REP #$30
    LDX #$1FFF
    TXS
    SEP #$20

;================ shut window

    LDA #$80
    STA $2100

;=== call init.asm

    JSL init

    CLI
    LDA #$81
    STA $4200

;================ write CGRAM
        
    STZ $2121

    LDA #$F0
    STA $2122

    LDA #$0A
    STA $2122

;=============== write into VRAM

    LDA #$80
    STA $2115

    LDX #$0000
    STX $2116

    LDX #$3412
    STX $2118

    LDA #$56
    STA $2118
    LDA #$78
    STA $2119

;=============== reboot screen
    LDA #$0F
    STA $2100

;============== game loop
loop:
    LDA #$FF
    STA !health

    LDX #$0000
    add_array_loop:
        LDA array1,X
        STA !health
        INX
        CPX #$0005
        BNE add_array_loop

    bra loop

array1:
    db $11,$22,$33,$44,$55