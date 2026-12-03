GammaDir_LP:
            OSLstEntry  $80,ColorGamma
            OSLstEntry  $81,HiResGamma
            EndLstEntry
GammaDir_HR:
            OSLstEntry  $80,HiResGamma
            EndLstEntry
GammaDir_FP:
            OSLstEntry  $80,GrayGamma
            EndLstEntry
GammaDir_GS:
            OSLstEntry  $80,RubikGamma
            EndLstEntry
ColorGamma:
            dc.l    ColorGamma_End-ColorGamma
            dc.w    $07D0,$5061,$6765,$2D57,$6869,$7465,$2047,$616D
            dc.w    $6D61,$0000,$0000,$0000,$0000,$0003,$0100,$0008
            dc.w    $0003,$0609,$0C10,$1012,$1315,$1616,$181B,$1C1E
            dc.w    $1F22,$2326,$282B,$2C2F,$3234,$373A,$3C3F,$4041
            dc.w    $4243,$4445,$4647,$4749,$4A4B,$4C4D,$4E4F,$5051
            dc.w    $5253,$5454,$5656,$5758,$595A,$5B5C,$5D5E,$5F60
            dc.w    $6162,$6364,$6566,$6768,$696A,$6B6C,$6D6E,$6F70
            dc.w    $7172,$7273,$7475,$7677,$7879,$7A7A,$7B7C,$7D7E
            dc.w    $7F81,$8283,$8384,$8586,$8788,$898A,$8A8B,$8C8D
            dc.w    $8E8F,$9091,$9293,$9394,$9596,$9798,$9899,$9A9B
            dc.w    $9C9D,$9E9F,$A0A1,$A1A2,$A3A4,$A4A5,$A6A7,$A8A8
            dc.w    $A9AA,$ABAC,$ADAD,$AEAF,$B0B1,$B2B2,$B3B4,$B5B5
            dc.w    $B6B7,$B8B8,$B9BA,$BBBC,$BCBD,$BEBF,$C0C0,$C1C2
            dc.w    $C3C3,$C4C5,$C6C6,$C7C8,$C9C9,$CACB,$CCCD,$CDCE
            dc.w    $CFD0,$D1D1,$D2D3,$D4D4,$D5D6,$D7D7,$D8D9,$DADA
            dc.w    $DBDC,$DDDE,$DEDF,$E0E1,$E1E2,$E3E4,$E4E5,$E6E7
            dc.w    $E7E8,$E9EA,$EAEB,$ECED,$EEEE,$EFF0,$F1F1,$F2F3
            dc.w    $F4F4,$F5F6,$F7F8,$F8F9,$FAFB,$FBFC,$FDFE,$FFFF
            dc.w    $0003,$0609,$0C10,$1018,$2020,$2223,$2425,$2728
            dc.w    $292C,$2D2E,$3032,$3437,$383A,$3D3F,$4041,$4242
            dc.w    $4344,$4445,$4647,$4849,$4A4A,$4B4C,$4D4E,$4F50
            dc.w    $5152,$5354,$5556,$5758,$595B,$5C5D,$5E5F,$6061
            dc.w    $6263,$6465,$6566,$6768,$696A,$6B6C,$6D6E,$6F70
            dc.w    $7171,$7273,$7474,$7576,$7778,$7979,$7A7B,$7C7D
            dc.w    $7E7F,$8081,$8283,$8484,$8586,$8788,$8889,$8A8B
            dc.w    $8C8D,$8E8E,$8F90,$9192,$9393,$9495,$9696,$9798
            dc.w    $999A,$9A9B,$9C9D,$9E9E,$9FA0,$A1A2,$A2A3,$A4A5
            dc.w    $A5A6,$A7A8,$A8A9,$AAAB,$ABAC,$ADAE,$AFAF,$B0B1
            dc.w    $B2B2,$B3B4,$B5B5,$B6B7,$B7B8,$B9BA,$BABB,$BCBD
            dc.w    $BDBE,$BFC0,$C1C1,$C2C3,$C3C4,$C5C6,$C6C7,$C8C9
            dc.w    $C9CA,$CBCC,$CCCD,$CECF,$CFD0,$D1D2,$D2D3,$D4D4
            dc.w    $D5D6,$D6D7,$D8D9,$D9DA,$DBDC,$DCDD,$DEDE,$DFE0
            dc.w    $E1E1,$E2E3,$E4E4,$E5E6,$E6E7,$E8E9,$E9EA,$EBEC
            dc.w    $ECED,$EEEF,$EFF0,$F1F2,$F2F3,$F4F4,$F5F6,$F7F7
            dc.w    $0002,$0508,$0A0D,$1010,$1020,$2022,$2323,$2425
            dc.w    $2527,$2829,$2A2C,$2D2E,$2F30,$3233,$3436,$3738
            dc.w    $3A3C,$3D3F,$4041,$4142,$4243,$4444,$4545,$4647
            dc.w    $4748,$494A,$4A4B,$4C4D,$4D4E,$4F4F,$5151,$5253
            dc.w    $5455,$5656,$5758,$595A,$5B5C,$5D5E,$5F60,$6061
            dc.w    $6262,$6364,$6465,$6666,$6768,$6969,$6A6B,$6C6C
            dc.w    $6D6E,$6F6F,$7071,$7272,$7374,$7475,$7677,$7778
            dc.w    $7979,$7A7B,$7C7C,$7D7E,$7F80,$8182,$8283,$8484
            dc.w    $8586,$8687,$8888,$898A,$8A8B,$8C8D,$8D8E,$8F90
            dc.w    $9091,$9192,$9393,$9495,$9596,$9797,$9899,$999A
            dc.w    $9B9B,$9C9D,$9D9E,$9FA0,$A0A1,$A1A2,$A3A3,$A4A4
            dc.w    $A5A6,$A6A7,$A7A8,$A9A9,$AAAB,$ABAC,$ADAD,$AEAF
            dc.w    $AFB0,$B0B1,$B2B2,$B3B3,$B4B5,$B5B6,$B6B7,$B8B8
            dc.w    $B9BA,$BABB,$BBBC,$BDBD,$BEBF,$BFC0,$C0C1,$C2C2
            dc.w    $C3C3,$C4C5,$C5C6,$C6C7,$C8C8,$C9C9,$CACB,$CBCC
            dc.w    $CCCD,$CECE,$CFD0,$D0D1,$D1D2,$D3D3,$D4D4,$D5D6
ColorGamma_End:
HiResGamma:
            dc.l    HiResGamma_End-HiResGamma
            dc.w    $07D1,$4D61,$6320,$5374,$6420,$4761,$6D6D,$6100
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
            dc.w    $F7F8,$F8F9,$FAFA,$FBFC,$FCFD,$FEFF
HiResGamma_End:
GrayGamma:
            dc.l    GrayGamma_End-GrayGamma
            dc.w    $07D2,$4D61,$6320,$4772,$6179,$2047,$616D,$6D61
            dc.w    $0000,$0000,$0000,$0000,$0001,$0100,$0008,$000A
            dc.w    $141D,$2326,$2B2E,$3032,$3437,$393B,$3C3E,$4041
            dc.w    $4244,$4547,$484A,$4B4D,$4E4F,$5051,$5254,$5556
            dc.w    $5758,$5A5B,$5C5D,$5E5F,$6061,$6364,$6566,$6768
            dc.w    $696A,$6B6C,$6D6E,$6F70,$7171,$7273,$7475,$7677
            dc.w    $7879,$7A7B,$7C7D,$7E7F,$8080,$8182,$8384,$8485
            dc.w    $8687,$8889,$8A8A,$8B8C,$8D8E,$8F90,$9091,$9292
            dc.w    $9394,$9596,$9797,$9899,$9A9A,$9B9C,$9D9E,$9E9F
            dc.w    $A0A1,$A1A2,$A3A3,$A4A5,$A6A7,$A7A8,$A9AA,$AAAB
            dc.w    $ACAD,$ADAE,$AFAF,$B0B1,$B2B2,$B3B4,$B4B5,$B6B6
            dc.w    $B7B7,$B8B9,$B9BA,$BBBC,$BCBD,$BEBE,$BFC0,$C0C1
            dc.w    $C2C2,$C3C4,$C5C5,$C6C6,$C7C8,$C8C9,$CACB,$CCCD
            dc.w    $CDCE,$CFCF,$D0D0,$D1D2,$D2D3,$D3D4,$D5D6,$D6D7
            dc.w    $D7D8,$D9D9,$DADA,$DBDC,$DDDD,$DEDF,$DFE0,$E0E1
            dc.w    $E2E3,$E3E4,$E5E5,$E6E6,$E7E7,$E8E8,$E9EA,$EAEB
            dc.w    $EBEC,$EDED,$EEEF,$F0F0,$F1F2,$F2F3,$F4F4,$F5F5
            dc.w    $F6F7,$F7F8,$F9FA,$FAFB,$FCFC,$FDFE,$FEFF
GrayGamma_End:
RubikGamma:
            dc.l    RubikGamma_End-RubikGamma
            dc.w    $07D3,$4D61,$6320,$5247,$4220,$4761,$6D6D,$6100
            dc.w    $0000,$0000,$0000,$0001,$0100,$0008,$0507,$0809
            dc.w    $0B0C,$0D0F,$1011,$1214,$1516,$1819,$1A1C,$1D1E
            dc.w    $2021,$2223,$2426,$2829,$2A2C,$2D2F,$3031,$3334
            dc.w    $3637,$3839,$3A3C,$3D3E,$4041,$4243,$4445,$4648
            dc.w    $494B,$4C4D,$4E4F,$5051,$5253,$5455,$5758,$595A
            dc.w    $5B5C,$5D5E,$5F60,$6163,$6365,$6567,$6769,$6A6B
            dc.w    $6C6D,$6E6F,$7071,$7273,$7475,$7677,$7879,$7A7A
            dc.w    $7B7C,$7D7E,$7F81,$8283,$8384,$8586,$8788,$898A
            dc.w    $8B8C,$8D8E,$8E90,$9091,$9293,$9394,$9596,$9798
            dc.w    $999A,$9B9C,$9D9E,$9FA0,$A0A1,$A2A3,$A4A4,$A5A6
            dc.w    $A7A8,$A9AA,$AAAC,$ADAD,$AEAE,$B0B1,$B2B3,$B3B4
            dc.w    $B5B6,$B7B8,$B9B9,$BABB,$BCBD,$BEBF,$BFC0,$C1C2
            dc.w    $C2C3,$C4C5,$C6C7,$C8C9,$CACB,$CCCD,$CDCE,$CECF
            dc.w    $D0D1,$D2D3,$D3D4,$D5D6,$D6D7,$D8D8,$D9DA,$DBDC
            dc.w    $DDDE,$DEDF,$E0E1,$E1E2,$E3E4,$E4E5,$E6E7,$E7E8
            dc.w    $E9EA,$EBEC,$EDEE,$EEEF,$EFF0,$F1F2,$F3F3,$F4F5
            dc.w    $F6F7,$F8F8,$F9F9,$FAFB,$FCFD,$FEFF
RubikGamma_End:
