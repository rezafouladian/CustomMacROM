            include "Include/ROMHeader.s"

            EXPORT  RsrcEntrywctb_0

            IMPORT  BaseOfROM,RsrcEntryDRVR_4

            SECTION "WindowMgrRsrc",CODE,ALIGN[16]
RsrcBase:

RsrcEntrycctb_0:
            dc.b    $78,$00,$00,$00,$00,$00,$00,$00 ; Resource 'cctb' 0 (52 bytes) - Combo mask
            dc.l    RsrcEntryDRVR_4-BaseOfROM       ; Next entry
            dc.l    Rsrccctb_0-BaseOfROM            ; Data
            dc.b    'cctb'                          ; Type
            dc.w    0                               ; ID
            dc.b    $58                             ; Attributes
            dc.b    0                               ; Name
            RsrcHdrAlign
            dc.l    $C0A00000,(Rsrccctb_0_End-Rsrccctb_0+27)&-16,$0000015C   ; Block header
Rsrccctb_0:
            dc.w    $0000,$0000,$0000,$0003,$0000,$0000,$0000,$0000
            dc.w    $0001,$FFFF,$FFFF,$FFFF,$0002,$0000,$0000,$0000
            dc.w    $0003,$FFFF,$FFFF,$FFFF,$0000,$0000,$0000,$0000
Rsrccctb_0_End:
            CNOP    0,16
RsrcEntrywctb_0:
            dc.b    $78,$00,$00,$00,$00,$00,$00,$00 ; Resource 'wctb' 0 (52 bytes) - Combo mask
            dc.l    RsrcEntrycctb_0-BaseOfROM       ; Next entry
            dc.l    Rsrcwctb_0-BaseOfROM            ; Data
            dc.b    'wctb'                          ; Type
            dc.w    0                               ; ID
            dc.b    $58                             ; Attributes
            dc.b    0                               ; Name
            RsrcHdrAlign
            dc.l    $C0A00000,(Rsrcwctb_0_End-Rsrcwctb_0+27)&-16,$00000154   ; Block header
Rsrcwctb_0:
            dc.w    $0000,$0000,$0000,$0004,$0000,$FFFF,$FFFF,$FFFF
            dc.w    $0001,$0000,$0000,$0000,$0002,$0000,$0000,$0000
            dc.w    $0003,$0000,$0000,$0000,$0004,$FFFF,$FFFF,$FFFF

Rsrcwctb_0_End:
            EVEN
