            include "Include/ROMHeader.s"

            EXPORT  RsrcEntryPACK_4_2

            IMPORT  BaseOfROM,RsrcEntryDRVR_51

            SECTION "InSANE_FP020",CODE,ALIGN[16]
RsrcBase:

; FP020.a: PACK 4 SANE floating point (68020)

RsrcEntryPACK_4_2:
            dc.b    $08,$00,$00,$00,$00,$00,$00,$00 ; Resource 'PACK' 4 (8308 bytes) - Combo mask
            dc.l    RsrcEntryDRVR_51-BaseOfROM      ; Next entry
            dc.l    FP020-BaseOfROM                 ; Data
            dc.b    'PACK'                          ; Type
            dc.w    4                               ; ID
            dc.b    $58                             ; Attributes
            dc.b    0                               ; Name
            RsrcHdrAlign
            dc.l    $C0A00000,(FP020_End-FP020+27)&-16,$000001CC   ; Block header

            include "Toolbox/InSANE/FPCTRL.s"
            include "Toolbox/InSANE/FPOPS.s"
            include "Toolbox/InSANE/FPBD.s"

FP020_End:
            EVEN
