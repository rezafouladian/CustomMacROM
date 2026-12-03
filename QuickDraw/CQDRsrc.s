            include "Include/ROMHeader.s"

            EXPORT  RsrcEntryclut_1

            IMPORT  BaseOfROM,RsrcEntrywctb_0

            SECTION "CQDRsrc",CODE,ALIGN[16]
RsrcBase:

RsrcEntrymitq_0:
            dc.b    $78,$00,$00,$00,$00,$00,$00,$00 ; Resource 'mitq' 0 (20 bytes) - Combo mask
            dc.l    RsrcEntrywctb_0-BaseOfROM       ; Next entry
            dc.l    Rsrcmitq_0-BaseOfROM            ; Data
            dc.b    'mitq'                          ; Type
            dc.w    0                               ; ID
            dc.b    $58                             ; Attributes
            dc.b    0                               ; Name
            RsrcHdrAlign
            dc.l    $C0A00000,(Rsrcmitq_0_End-Rsrcmitq_0+27)&-16,$0000014C   ; Block header
Rsrcmitq_0:
            dc.l    $000012A0,$00002200,$00003C00,$00000000
Rsrcmitq_0_End:
            CNOP    0,16
RsrcEntrygama_0:
            dc.b    $78,$00,$00,$00,$00,$00,$00,$00 ; Resource 'gama' 0 "StdGamma" (276 bytes) - Combo mask
            dc.l    RsrcEntrymitq_0-BaseOfROM       ; Next entry
            dc.l    Rsrcgama_0-BaseOfROM            ; Data
            dc.b    'gama'                          ; Type
            dc.w    0                               ; ID
            dc.b    $58                             ; Attributes
            dc.b    8,'StdGamma'                    ; Name
            RsrcHdrAlign
            dc.l    $C0A00000,(Rsrcgama_0_End-Rsrcgama_0+27)&-16,$00000144   ; Block header
Rsrcgama_0:
            dc.w    $0000,$0000,$0000,$0001,$0100,$0008,$0005,$090B
            dc.w    $0E10,$1315,$1719,$1B1D,$1E20,$2224,$2527,$282A
            dc.w    $2C2D,$2F30,$3133,$3436,$3738,$3A3B,$3C3E,$3F40
            dc.w    $4243,$4445,$4748,$494A,$4B4D,$4E4F,$5051,$5254
            dc.w    $5556,$5758,$595A,$5B5C,$5E5F,$6061,$6263,$6465
            dc.w    $6667,$6869,$6A6B,$6C6D,$6E6F,$7071,$7273,$7475
            dc.w    $7677,$7879,$7A7B,$7C7D,$7E7F,$8081,$8182,$8384
            dc.w    $8586,$8788,$898A,$8B8C,$8C8D,$8E8F,$9091,$9293
            dc.w    $9495,$9596,$9798,$999A,$9B9B,$9C9D,$9E9F,$A0A1
            dc.w    $A1A2,$A3A4,$A5A6,$A6A7,$A8A9,$AAAB,$ABAC,$ADAE
            dc.w    $AFB0,$B0B1,$B2B3,$B4B4,$B5B6,$B7B8,$B8B9,$BABB
            dc.w    $BCBC,$BDBE,$BFC0,$C0C1,$C2C3,$C3C4,$C5C6,$C7C7
            dc.w    $C8C9,$CACA,$CBCC,$CDCD,$CECF,$D0D0,$D1D2,$D3D3
            dc.w    $D4D5,$D6D6,$D7D8,$D9D9,$DADB,$DCDC,$DDDE,$DFDF
            dc.w    $E0E1,$E1E2,$E3E4,$E4E5,$E6E7,$E7E8,$E9E9,$EAEB
            dc.w    $ECEC,$EDEE,$EEEF,$F0F1,$F1F2,$F3F3,$F4F5,$F5F6
            dc.w    $F7F8,$F8F9,$FAFA,$FBFC,$FCFD,$FEFF,$0000,$0000
Rsrcgama_0_End:
            CNOP    0,16
RsrcEntryclut_127:
            dc.b    $78,$00,$00,$00,$00,$00,$00,$00 ; Resource 'clut' 127 "DefQDColors" (84 bytes) - Combo mask
            dc.l    RsrcEntrygama_0-BaseOfROM       ; Next entry
            dc.l    Rsrcclut_127-BaseOfROM          ; Data
            dc.b    'clut'                          ; Type
            dc.w    127                             ; ID
            dc.b    $58                             ; Attributes
            dc.b    11,'DefQDColors'                ; Name
            RsrcHdrAlign
            dc.l    $C0A00000,(Rsrcclut_127_End-Rsrcclut_127+27)&-16,$0000013C   ; Block header
Rsrcclut_127:
            dc.w    $0000,$007F,$0000,$0007,$0000,$0000,$0000,$0000
            dc.w    $0001,$FC00,$F37D,$052F,$0002,$F2D7,$0856,$84EC
            dc.w    $0003,$DD6B,$08C2,$06A2,$0004,$0241,$AB54,$EAFF
            dc.w    $0005,$0000,$64AF,$11B0,$0006,$0000,$0000,$D400
            dc.w    $0007,$FFFF,$FFFF,$FFFF,$0000,$0000,$0000,$0000
Rsrcclut_127_End:
            CNOP    0,16
RsrcEntryclut_8:
            dc.b    $78,$00,$00,$00,$00,$00,$00,$00 ; Resource 'clut' 8 "8BitStd" (2068 bytes) - Combo mask
            dc.l    RsrcEntryclut_127-BaseOfROM     ; Next entry
            dc.l    Rsrcclut_8-BaseOfROM            ; Data
            dc.b    'clut'                          ; Type
            dc.w    8                               ; ID
            dc.b    $58                             ; Attributes
            dc.b    7,'8BitStd'                     ; Name
            RsrcHdrAlign
            dc.l    $C0A00000,(Rsrcclut_8_End-Rsrcclut_8+27)&-16,$00000134   ; Block header
Rsrcclut_8:
            dc.w    $0000,$0008,$8000,$00FF,$0000,$FFFF,$FFFF,$FFFF
            dc.w    $0000,$FFFF,$FFFF,$CCCC,$0000,$FFFF,$FFFF,$9999
            dc.w    $0000,$FFFF,$FFFF,$6666,$0000,$FFFF,$FFFF,$3333
            dc.w    $0000,$FFFF,$FFFF,$0000,$0000,$FFFF,$CCCC,$FFFF
            dc.w    $0000,$FFFF,$CCCC,$CCCC,$0000,$FFFF,$CCCC,$9999
            dc.w    $0000,$FFFF,$CCCC,$6666,$0000,$FFFF,$CCCC,$3333
            dc.w    $0000,$FFFF,$CCCC,$0000,$0000,$FFFF,$9999,$FFFF
            dc.w    $0000,$FFFF,$9999,$CCCC,$0000,$FFFF,$9999,$9999
            dc.w    $0000,$FFFF,$9999,$6666,$0000,$FFFF,$9999,$3333
            dc.w    $0000,$FFFF,$9999,$0000,$0000,$FFFF,$6666,$FFFF
            dc.w    $0000,$FFFF,$6666,$CCCC,$0000,$FFFF,$6666,$9999
            dc.w    $0000,$FFFF,$6666,$6666,$0000,$FFFF,$6666,$3333
            dc.w    $0000,$FFFF,$6666,$0000,$0000,$FFFF,$3333,$FFFF
            dc.w    $0000,$FFFF,$3333,$CCCC,$0000,$FFFF,$3333,$9999
            dc.w    $0000,$FFFF,$3333,$6666,$0000,$FFFF,$3333,$3333
            dc.w    $0000,$FFFF,$3333,$0000,$0000,$FFFF,$0000,$FFFF
            dc.w    $0000,$FFFF,$0000,$CCCC,$0000,$FFFF,$0000,$9999
            dc.w    $0000,$FFFF,$0000,$6666,$0000,$FFFF,$0000,$3333
            dc.w    $0000,$FFFF,$0000,$0000,$0000,$CCCC,$FFFF,$FFFF
            dc.w    $0000,$CCCC,$FFFF,$CCCC,$0000,$CCCC,$FFFF,$9999
            dc.w    $0000,$CCCC,$FFFF,$6666,$0000,$CCCC,$FFFF,$3333
            dc.w    $0000,$CCCC,$FFFF,$0000,$0000,$CCCC,$CCCC,$FFFF
            dc.w    $0000,$CCCC,$CCCC,$CCCC,$0000,$CCCC,$CCCC,$9999
            dc.w    $0000,$CCCC,$CCCC,$6666,$0000,$CCCC,$CCCC,$3333
            dc.w    $0000,$CCCC,$CCCC,$0000,$0000,$CCCC,$9999,$FFFF
            dc.w    $0000,$CCCC,$9999,$CCCC,$0000,$CCCC,$9999,$9999
            dc.w    $0000,$CCCC,$9999,$6666,$0000,$CCCC,$9999,$3333
            dc.w    $0000,$CCCC,$9999,$0000,$0000,$CCCC,$6666,$FFFF
            dc.w    $0000,$CCCC,$6666,$CCCC,$0000,$CCCC,$6666,$9999
            dc.w    $0000,$CCCC,$6666,$6666,$0000,$CCCC,$6666,$3333
            dc.w    $0000,$CCCC,$6666,$0000,$0000,$CCCC,$3333,$FFFF
            dc.w    $0000,$CCCC,$3333,$CCCC,$0000,$CCCC,$3333,$9999
            dc.w    $0000,$CCCC,$3333,$6666,$0000,$CCCC,$3333,$3333
            dc.w    $0000,$CCCC,$3333,$0000,$0000,$CCCC,$0000,$FFFF
            dc.w    $0000,$CCCC,$0000,$CCCC,$0000,$CCCC,$0000,$9999
            dc.w    $0000,$CCCC,$0000,$6666,$0000,$CCCC,$0000,$3333
            dc.w    $0000,$CCCC,$0000,$0000,$0000,$9999,$FFFF,$FFFF
            dc.w    $0000,$9999,$FFFF,$CCCC,$0000,$9999,$FFFF,$9999
            dc.w    $0000,$9999,$FFFF,$6666,$0000,$9999,$FFFF,$3333
            dc.w    $0000,$9999,$FFFF,$0000,$0000,$9999,$CCCC,$FFFF
            dc.w    $0000,$9999,$CCCC,$CCCC,$0000,$9999,$CCCC,$9999
            dc.w    $0000,$9999,$CCCC,$6666,$0000,$9999,$CCCC,$3333
            dc.w    $0000,$9999,$CCCC,$0000,$0000,$9999,$9999,$FFFF
            dc.w    $0000,$9999,$9999,$CCCC,$0000,$9999,$9999,$9999
            dc.w    $0000,$9999,$9999,$6666,$0000,$9999,$9999,$3333
            dc.w    $0000,$9999,$9999,$0000,$0000,$9999,$6666,$FFFF
            dc.w    $0000,$9999,$6666,$CCCC,$0000,$9999,$6666,$9999
            dc.w    $0000,$9999,$6666,$6666,$0000,$9999,$6666,$3333
            dc.w    $0000,$9999,$6666,$0000,$0000,$9999,$3333,$FFFF
            dc.w    $0000,$9999,$3333,$CCCC,$0000,$9999,$3333,$9999
            dc.w    $0000,$9999,$3333,$6666,$0000,$9999,$3333,$3333
            dc.w    $0000,$9999,$3333,$0000,$0000,$9999,$0000,$FFFF
            dc.w    $0000,$9999,$0000,$CCCC,$0000,$9999,$0000,$9999
            dc.w    $0000,$9999,$0000,$6666,$0000,$9999,$0000,$3333
            dc.w    $0000,$9999,$0000,$0000,$0000,$6666,$FFFF,$FFFF
            dc.w    $0000,$6666,$FFFF,$CCCC,$0000,$6666,$FFFF,$9999
            dc.w    $0000,$6666,$FFFF,$6666,$0000,$6666,$FFFF,$3333
            dc.w    $0000,$6666,$FFFF,$0000,$0000,$6666,$CCCC,$FFFF
            dc.w    $0000,$6666,$CCCC,$CCCC,$0000,$6666,$CCCC,$9999
            dc.w    $0000,$6666,$CCCC,$6666,$0000,$6666,$CCCC,$3333
            dc.w    $0000,$6666,$CCCC,$0000,$0000,$6666,$9999,$FFFF
            dc.w    $0000,$6666,$9999,$CCCC,$0000,$6666,$9999,$9999
            dc.w    $0000,$6666,$9999,$6666,$0000,$6666,$9999,$3333
            dc.w    $0000,$6666,$9999,$0000,$0000,$6666,$6666,$FFFF
            dc.w    $0000,$6666,$6666,$CCCC,$0000,$6666,$6666,$9999
            dc.w    $0000,$6666,$6666,$6666,$0000,$6666,$6666,$3333
            dc.w    $0000,$6666,$6666,$0000,$0000,$6666,$3333,$FFFF
            dc.w    $0000,$6666,$3333,$CCCC,$0000,$6666,$3333,$9999
            dc.w    $0000,$6666,$3333,$6666,$0000,$6666,$3333,$3333
            dc.w    $0000,$6666,$3333,$0000,$0000,$6666,$0000,$FFFF
            dc.w    $0000,$6666,$0000,$CCCC,$0000,$6666,$0000,$9999
            dc.w    $0000,$6666,$0000,$6666,$0000,$6666,$0000,$3333
            dc.w    $0000,$6666,$0000,$0000,$0000,$3333,$FFFF,$FFFF
            dc.w    $0000,$3333,$FFFF,$CCCC,$0000,$3333,$FFFF,$9999
            dc.w    $0000,$3333,$FFFF,$6666,$0000,$3333,$FFFF,$3333
            dc.w    $0000,$3333,$FFFF,$0000,$0000,$3333,$CCCC,$FFFF
            dc.w    $0000,$3333,$CCCC,$CCCC,$0000,$3333,$CCCC,$9999
            dc.w    $0000,$3333,$CCCC,$6666,$0000,$3333,$CCCC,$3333
            dc.w    $0000,$3333,$CCCC,$0000,$0000,$3333,$9999,$FFFF
            dc.w    $0000,$3333,$9999,$CCCC,$0000,$3333,$9999,$9999
            dc.w    $0000,$3333,$9999,$6666,$0000,$3333,$9999,$3333
            dc.w    $0000,$3333,$9999,$0000,$0000,$3333,$6666,$FFFF
            dc.w    $0000,$3333,$6666,$CCCC,$0000,$3333,$6666,$9999
            dc.w    $0000,$3333,$6666,$6666,$0000,$3333,$6666,$3333
            dc.w    $0000,$3333,$6666,$0000,$0000,$3333,$3333,$FFFF
            dc.w    $0000,$3333,$3333,$CCCC,$0000,$3333,$3333,$9999
            dc.w    $0000,$3333,$3333,$6666,$0000,$3333,$3333,$3333
            dc.w    $0000,$3333,$3333,$0000,$0000,$3333,$0000,$FFFF
            dc.w    $0000,$3333,$0000,$CCCC,$0000,$3333,$0000,$9999
            dc.w    $0000,$3333,$0000,$6666,$0000,$3333,$0000,$3333
            dc.w    $0000,$3333,$0000,$0000,$0000,$0000,$FFFF,$FFFF
            dc.w    $0000,$0000,$FFFF,$CCCC,$0000,$0000,$FFFF,$9999
            dc.w    $0000,$0000,$FFFF,$6666,$0000,$0000,$FFFF,$3333
            dc.w    $0000,$0000,$FFFF,$0000,$0000,$0000,$CCCC,$FFFF
            dc.w    $0000,$0000,$CCCC,$CCCC,$0000,$0000,$CCCC,$9999
            dc.w    $0000,$0000,$CCCC,$6666,$0000,$0000,$CCCC,$3333
            dc.w    $0000,$0000,$CCCC,$0000,$0000,$0000,$9999,$FFFF
            dc.w    $0000,$0000,$9999,$CCCC,$0000,$0000,$9999,$9999
            dc.w    $0000,$0000,$9999,$6666,$0000,$0000,$9999,$3333
            dc.w    $0000,$0000,$9999,$0000,$0000,$0000,$6666,$FFFF
            dc.w    $0000,$0000,$6666,$CCCC,$0000,$0000,$6666,$9999
            dc.w    $0000,$0000,$6666,$6666,$0000,$0000,$6666,$3333
            dc.w    $0000,$0000,$6666,$0000,$0000,$0000,$3333,$FFFF
            dc.w    $0000,$0000,$3333,$CCCC,$0000,$0000,$3333,$9999
            dc.w    $0000,$0000,$3333,$6666,$0000,$0000,$3333,$3333
            dc.w    $0000,$0000,$3333,$0000,$0000,$0000,$0000,$FFFF
            dc.w    $0000,$0000,$0000,$CCCC,$0000,$0000,$0000,$9999
            dc.w    $0000,$0000,$0000,$6666,$0000,$0000,$0000,$3333
            dc.w    $0000,$EEEE,$0000,$0000,$0000,$DDDD,$0000,$0000
            dc.w    $0000,$BBBB,$0000,$0000,$0000,$AAAA,$0000,$0000
            dc.w    $0000,$8888,$0000,$0000,$0000,$7777,$0000,$0000
            dc.w    $0000,$5555,$0000,$0000,$0000,$4444,$0000,$0000
            dc.w    $0000,$2222,$0000,$0000,$0000,$1111,$0000,$0000
            dc.w    $0000,$0000,$EEEE,$0000,$0000,$0000,$DDDD,$0000
            dc.w    $0000,$0000,$BBBB,$0000,$0000,$0000,$AAAA,$0000
            dc.w    $0000,$0000,$8888,$0000,$0000,$0000,$7777,$0000
            dc.w    $0000,$0000,$5555,$0000,$0000,$0000,$4444,$0000
            dc.w    $0000,$0000,$2222,$0000,$0000,$0000,$1111,$0000
            dc.w    $0000,$0000,$0000,$EEEE,$0000,$0000,$0000,$DDDD
            dc.w    $0000,$0000,$0000,$BBBB,$0000,$0000,$0000,$AAAA
            dc.w    $0000,$0000,$0000,$8888,$0000,$0000,$0000,$7777
            dc.w    $0000,$0000,$0000,$5555,$0000,$0000,$0000,$4444
            dc.w    $0000,$0000,$0000,$2222,$0000,$0000,$0000,$1111
            dc.w    $0000,$EEEE,$EEEE,$EEEE,$0000,$DDDD,$DDDD,$DDDD
            dc.w    $0000,$BBBB,$BBBB,$BBBB,$0000,$AAAA,$AAAA,$AAAA
            dc.w    $0000,$8888,$8888,$8888,$0000,$7777,$7777,$7777
            dc.w    $0000,$5555,$5555,$5555,$0000,$4444,$4444,$4444
            dc.w    $0000,$2222,$2222,$2222,$0000,$1111,$1111,$1111
            dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
Rsrcclut_8_End:
            CNOP    0,16
RsrcEntryclut_4:
            dc.b    $78,$00,$00,$00,$00,$00,$00,$00 ; Resource 'clut' 4 "4BitStd" (148 bytes) - Combo mask
            dc.l    RsrcEntryclut_8-BaseOfROM       ; Next entry
            dc.l    Rsrcclut_4-BaseOfROM            ; Data
            dc.b    'clut'                          ; Type
            dc.w    4                               ; ID
            dc.b    $58                             ; Attributes
            dc.b    7,'4BitStd'                     ; Name
            RsrcHdrAlign
            dc.l    $C0A00000,(Rsrcclut_4_End-Rsrcclut_4+27)&-16,$0000012C   ; Block header
Rsrcclut_4:
            dc.w    $0000,$0004,$8000,$000F,$0000,$FFFF,$FFFF,$FFFF
            dc.w    $0000,$FC00,$F37D,$052F,$0000,$FFFF,$648A,$028C
            dc.w    $0000,$DD6B,$08C2,$06A2,$0000,$F2D7,$0856,$84EC
            dc.w    $0000,$46E3,$0000,$A53E,$0000,$0000,$0000,$D400
            dc.w    $0000,$0241,$AB54,$EAFF,$0000,$1F21,$B793,$1431
            dc.w    $0000,$0000,$64AF,$11B0,$0000,$5600,$2C9D,$0524
            dc.w    $0000,$90D7,$7160,$3A34,$0000,$C000,$C000,$C000
            dc.w    $0000,$8000,$8000,$8000,$0000,$4000,$4000,$4000
            dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
Rsrcclut_4_End:
            CNOP    0,16
RsrcEntryclut_2:
            dc.b    $78,$00,$00,$00,$00,$00,$00,$00 ; Resource 'clut' 2 "2BitStd" (52 bytes) - Combo mask
            dc.l    RsrcEntryclut_4-BaseOfROM       ; Next entry
            dc.l    Rsrcclut_2-BaseOfROM            ; Data
            dc.b    'clut'                          ; Type
            dc.w    2                               ; ID
            dc.b    $58                             ; Attributes
            dc.b    7,'2BitStd'                     ; Name
            RsrcHdrAlign
            dc.l    $C0A00000,(Rsrcclut_2_End-Rsrcclut_2+27)&-16,$00000124   ; Block header
Rsrcclut_2:
            dc.w    $0000,$0002,$8000,$0003,$0000,$FFFF,$FFFF,$FFFF
            dc.w    $0000,$ACAC,$ACAC,$ACAC,$0000,$5555,$5555,$5555
            dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
Rsrcclut_2_End:
            CNOP    0,16
RsrcEntryclut_1:
            dc.b    $78,$00,$00,$00,$00,$00,$00,$00 ; Resource 'clut' 1 "1BitStd" (36 bytes) - Combo mask
            dc.l    RsrcEntryclut_2-BaseOfROM       ; Next entry
            dc.l    Rsrcclut_1-BaseOfROM            ; Data
            dc.b    'clut'                          ; Type
            dc.w    1                               ; ID
            dc.b    $58                             ; Attributes
            dc.b    7,'1BitStd'                     ; Name
            RsrcHdrAlign
            dc.l    $C0A00000,(Rsrcclut_1_End-Rsrcclut_1+27)&-16,$0000011C   ; Block header
Rsrcclut_1:
            dc.w    $0000,$0001,$8000,$0001,$0000,$FFFF,$FFFF,$FFFF
            dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000

Rsrcclut_1_End:
            EVEN
