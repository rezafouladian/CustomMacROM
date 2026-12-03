            include "Include/ROMHeader.s"

OSLstEntry: MACRO
            dc.l    ((\1)<<24)|(((\2)-*)&$FFFFFF)
            ENDM
DatLstEntry: MACRO
            dc.l    ((\1)<<24)|((\2)&$FFFFFF)
            ENDM
EndLstEntry: MACRO
            dc.l    $FF000000
            ENDM

; sResource list ids
sRsrcType       EQU     $01
sRsrcName       EQU     $02
sRsrcIcon       EQU     $03
sRsrcDrvrDir    EQU     $04
sRsrcLoadRec    EQU     $05
sRsrcBootRec    EQU     $06
sRsrcFlags      EQU     $07
sRsrcHWDevId    EQU     $08
minorBaseOS     EQU     $0A
minorLength     EQU     $0B
majorBaseOS     EQU     $0C
majorLength     EQU     $0D
sRsrcCIcon      EQU     $0F
sRsrcIcl8       EQU     $10
sRsrcIcl4       EQU     $11
boardId         EQU     $20
pRAMInitData    EQU     $21
primaryInit     EQU     $22
timeOutConst    EQU     $23
vendorInfo      EQU     $24
boardFlags      EQU     $25
secondaryInit   EQU     $26
sGammaDir       EQU     $40
sRsrcVidNames   EQU     $41
sVidAuxParams   EQU     $7B
sVidAttributes  EQU     $7D
sVidParmDir     EQU     $7E
; video modes (display sResources)
oneBitMode      EQU     $80
twoBitMode      EQU     $81
fourBitMode     EQU     $82
eightBitMode    EQU     $83
sixteenBitMode  EQU     $84
thirtyTwoBitMode EQU    $85
; CPU sResources
CPU_FlagsID     EQU     $80
MajRAMSp        EQU     $81
MinROMSp        EQU     $82
; video mode lists
mVidParams      EQU     $01
mTable          EQU     $02
mPageCnt        EQU     $03
mDevType        EQU     $04
; vendor info
vendorId        EQU     $01
serialNum       EQU     $02
revLevel        EQU     $03
partNum         EQU     $04
Date            EQU     $05
; driver directories
sMacOS68020     EQU     $02
; sRsrcType categories
catBoard        EQU     $01
catDisplay      EQU     $03
catNetwork      EQU     $04
catCPU          EQU     $0A
; sExec blocks
sCPU68020       EQU     2

            SECTION "DeclData",CODE,ALIGN[16]

DeclData_Start:
            include "DeclData/DeclDataRsrc.s"
            include "DeclData/DeclVideo/Gamma/Gamma.s"
            include "DeclData/DeclVideo/VideoModes.s"
            include "DeclData/PrimaryInit.s"
            include "DeclData/DeclVideo/RBV/RBVDriver.s"
            include "DeclData/DeclVideo/V8/V8Driver.s"
            include "DeclData/DeclVideo/DAFB/DAFBDriver.s"
            include "DeclData/DeclVideo/Tim/TimDriver.s"
            include "DeclData/DeclVideo/Apollo/ApolloDriver.s"
            include "DeclData/DeclVideo/DBLite/DBLiteDriver.s"
            include "DeclData/DeclNet/Sonic/SonicEnet.s"

sSonicDrvrDir_End:

            ; the 20-byte format block ends the ROM: this puts its end on a
            ; 16-byte boundary, so the size is a multiple of 16 and the
            ; section (ALIGN[16]) can end at the end of the ROM
            CNOP    12,16

; The format block: the Slot Manager finds it at the very end of the ROM
FormatBlock:
            dc.l    (sRsrcDir-*)&$FFFFFF            ; offset to the sResource directory
            dc.l    EndOfROM-DeclData_Start         ; length of the declaration data
            dc.l    0                               ; CRC: build/build.sh writes it
            dc.b    1                               ; ROM revision level
            dc.b    1                               ; format: Apple
            dc.l    $5A932BC7                       ; test pattern
            dc.b    0                               ; reserved
            dc.b    $0F                             ; byte lanes: all four
EndOfROM:
