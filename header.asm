org $00FFB0

;==header variables===
!ExpansioRAMSize = $00
!SpecialVersion = $00
!CartridgeType = $00
!MapMode = $20
!ROMSize = $0C
!RAMSize = $00
!DestinationCode = $10
!FixedValue = $33
!MaskROMVersion = $01
!ComplementCheck = $FFFF
!CheckSum = $FFFF
;===inner header===
db "KA"
db "KAKA"
db $00,$00,$00,$00,$00,$00,$00
db !ExpansioRAMSize
db !SpecialVersion
db !CartridgeType
db "As Aventura Medieval "
db !MapMode
db !CartridgeType
db !ROMSize
db !RAMSize
db !DestinationCode
db !FixedValue
db !MaskROMVersion
dw !ComplementCheck
dw !CheckSum

;=========VECTOR==========
;=========Nactive================
db $01,$02,$03,$04
db $01,$02 ; coprocessor
db $01,$02 ; break
db $01,$02 ; abort
dw nmi
db $01,$02 ;
dw irq
;=========Emulated===============
db $00,$00,$00,$00
db $01,$02 ; coprocessor
db $01,$02 ;
db $01,$02 ; abort
dw nmi
dw reset
dw irq