sRsrcDir:
            OSLstEntry  $01,sRsrc_BdMacII
            OSLstEntry  $02,sRsrc_BdMacIIx
            OSLstEntry  $03,sRsrc_BdMacIIcx
            OSLstEntry  $04,sRsrc_BdMacSE30
            OSLstEntry  $06,sRsrc_BdMacIIci
            OSLstEntry  $08,sRsrc_BdMacIIfx
            OSLstEntry  $0D,sRsrc_BdErickson
            OSLstEntry  $0E,sRsrc_BdElsie
            OSLstEntry  $0F,sRsrc_BdEclipse
            OSLstEntry  $10,sRsrc_BdTIM
            OSLstEntry  $11,sRsrc_BdSpike
            OSLstEntry  $12,sRsrc_BdApollo
            OSLstEntry  $15,sRsrc_BdZydeco
            OSLstEntry  $81,sRsrc_VidRbvFPa
            OSLstEntry  $82,sRsrc_VidRbvGSa
            OSLstEntry  $86,sRsrc_VidRbvHRa
            OSLstEntry  $87,sRsrc_VidRbvSEa
            OSLstEntry  $89,sRsrc_VidRbvFPc
            OSLstEntry  $8A,sRsrc_VidRbvGSd
            OSLstEntry  $8E,sRsrc_VidRbvHRd
            OSLstEntry  $8F,sRsrc_VidRbvSEd
            OSLstEntry  $91,sRsrc_VidRbvFPb
            OSLstEntry  $92,sRsrc_VidRbvGSb
            OSLstEntry  $96,sRsrc_VidRbvHRb
            OSLstEntry  $97,sRsrc_VidRbvSEb
            OSLstEntry  $9A,sRsrc_VidRbvGSc
            OSLstEntry  $9E,sRsrc_VidRbvHRc
            OSLstEntry  $9F,sRsrc_VidRbvSEc
            OSLstEntry  $A2,sRsrc_Vid_V8_GSa
            OSLstEntry  $A3,sRsrc_Vid_V8_VGAa
            OSLstEntry  $A6,sRsrc_Vid_V8_HRa
            OSLstEntry  $AA,sRsrc_Vid_V8_GSb
            OSLstEntry  $AB,sRsrc_Vid_V8_VGAb
            OSLstEntry  $AE,sRsrc_Vid_V8_HRb
            OSLstEntry  $B2,sRsrc_Vid_V8_A2Ema
            OSLstEntry  $B6,sRsrc_Vid_V8_xB6
            OSLstEntry  $BA,sRsrc_Vid_V8_A2Emb
            OSLstEntry  $C0,sRsrc_Vid_DAFB_FPa
            OSLstEntry  $C1,sRsrc_Vid_DAFB_FPb
            OSLstEntry  $C2,sRsrc_Vid_DAFB_GSa
            OSLstEntry  $C3,sRsrc_Vid_DAFB_GSb
            OSLstEntry  $C4,sRsrc_Vid_DAFB_2Pa
            OSLstEntry  $C5,sRsrc_Vid_DAFB_2Pb
            OSLstEntry  $C6,sRsrc_Vid_DAFB_LPa
            OSLstEntry  $C7,sRsrc_Vid_DAFB_LPb
            OSLstEntry  $C8,sRsrc_Vid_DAFB_HRa
            OSLstEntry  $C9,sRsrc_Vid_DAFB_HRb
            OSLstEntry  $CA,sRsrc_Vid_DAFB_VGAa
            OSLstEntry  $CB,sRsrc_Vid_DAFB_VGAb
            OSLstEntry  $CC,sRsrc_Vid_DAFB_RGBFPa
            OSLstEntry  $CD,sRsrc_Vid_DAFB_RGBFPb
            OSLstEntry  $CE,sRsrc_Vid_DAFB_RGB2Pa
            OSLstEntry  $CF,sRsrc_Vid_DAFB_RGB2Pb
            OSLstEntry  $D0,sRsrc_Vid_DAFB_NTSCSTa
            OSLstEntry  $D1,sRsrc_Vid_DAFB_NTSCSTb
            OSLstEntry  $D2,sRsrc_Vid_DAFB_NTSCFFa
            OSLstEntry  $D3,sRsrc_Vid_DAFB_NTSCFFb
            OSLstEntry  $D4,sRsrc_Vid_DAFB_PALSTa
            OSLstEntry  $D5,sRsrc_Vid_DAFB_PALSTb
            OSLstEntry  $D6,sRsrc_Vid_DAFB_PALFFa
            OSLstEntry  $D7,sRsrc_Vid_DAFB_PALFFb
            OSLstEntry  $D9,sRsrc_Vid_DAFB_NTSCconvST
            OSLstEntry  $DB,sRsrc_Vid_DAFB_NTSCconvFF
            OSLstEntry  $DD,sRsrc_Vid_DAFB_PALconvST
            OSLstEntry  $DF,sRsrc_Vid_DAFB_PALconvFF
            OSLstEntry  $E0,sRsrc_Vid_Tim_LCD
            OSLstEntry  $E1,sRsrc_Vid_Apollo
            OSLstEntry  $E2,sRsrc_Vid_GSC_LCD
            OSLstEntry  $EA,sRsrc_Vid_DAFB_xEA
            OSLstEntry  $EB,sRsrc_Vid_DAFB_xEB
            OSLstEntry  $ED,sRsrc_Vid_DAFB_RGBFPbx
            OSLstEntry  $EF,sRsrc_Vid_DAFB_RGB2Pbx
            OSLstEntry  $F0,sRsrc_CPUMac030
            OSLstEntry  $F1,sRsrc_CPUMac040
            OSLstEntry  $FD,sRsrc_Sonic
            OSLstEntry  $FE,sRsrc_DoubleExposure
            EndLstEntry
sRsrc_BdMacII:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_II
            DatLstEntry boardId,$10
            OSLstEntry  primaryInit,sPrimaryInitRec
            OSLstEntry  vendorInfo,VendorInfoRec
            EndLstEntry
Name_Macintosh_II:
            dc.b    'Macintosh II',0
            CNOP    0,2
sRsrc_BdMacIIx:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_IIx
            DatLstEntry boardId,$21
            OSLstEntry  vendorInfo,VendorInfoRec
            EndLstEntry
Name_Macintosh_IIx:
            dc.b    'Macintosh IIx',0
sRsrc_BdMacIIcx:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_IIcx
            DatLstEntry boardId,$23
            OSLstEntry  vendorInfo,VendorInfoRec
            EndLstEntry
Name_Macintosh_IIcx:
            dc.b    'Macintosh IIcx',0
            CNOP    0,2
sRsrc_BdMacSE30:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_SE_30_Built_In_Video
            DatLstEntry boardId,$22
            OSLstEntry  vendorInfo,VendorInfoRec
            EndLstEntry
Name_Macintosh_SE_30_Built_In_Video:
            dc.b    'Macintosh SE/30 Built-In Video',0
            CNOP    0,2
sRsrc_BdMacIIci:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_IIci_Built_In_Video
            DatLstEntry boardId,$1F
            OSLstEntry  vendorInfo,VendorInfoRec
            EndLstEntry
Name_Macintosh_IIci_Built_In_Video:
            dc.b    'Macintosh IIci Built-In Video',0
sRsrc_BdMacIIfx:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_IIfx
            DatLstEntry boardId,$24
            OSLstEntry  vendorInfo,VendorInfoRec
            EndLstEntry
Name_Macintosh_IIfx:
            dc.b    'Macintosh IIfx',0
            CNOP    0,2
sRsrc_BdErickson:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_A_Built_In_Video
            DatLstEntry boardId,$28
            OSLstEntry  vendorInfo,VendorInfoRec
            EndLstEntry
Name_Macintosh_A_Built_In_Video:
            dc.b    'Macintosh A Built-In Video',0
            CNOP    0,2
sRsrc_BdElsie:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_B_Built_In_Video
            DatLstEntry boardId,$29
            OSLstEntry  vendorInfo,VendorInfoRec
            EndLstEntry
Name_Macintosh_B_Built_In_Video:
            dc.b    'Macintosh B Built-In Video',0
            CNOP    0,2
sRsrc_BdEclipse:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_C_Built_In_Video
            OSLstEntry  sRsrcIcon,BdEclipse_Icon
            DatLstEntry boardId,$2B
            OSLstEntry  vendorInfo,VendorInfoRec
            OSLstEntry  sRsrcVidNames,BdEclipse_VidNames
            EndLstEntry
Name_Macintosh_C_Built_In_Video:
            dc.b    'Macintosh C Built-In Video',0
            CNOP    0,2
sRsrc_BdTIM:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_D_Built_In_Video
            OSLstEntry  sRsrcIcon,BdTIM_Icon
            DatLstEntry boardId,$2A
            OSLstEntry  vendorInfo,VendorInfoRec
            OSLstEntry  sRsrcVidNames,BdTIM_VidNames
            EndLstEntry
Name_Macintosh_D_Built_In_Video:
            dc.b    'Macintosh D Built-In Video',0
            CNOP    0,2
sRsrc_BdSpike:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_E_Built_In_Video
            OSLstEntry  sRsrcIcon,BdEclipse_Icon
            DatLstEntry boardId,$33
            OSLstEntry  vendorInfo,VendorInfoRec
            OSLstEntry  sRsrcVidNames,BdEclipse_VidNames
            EndLstEntry
Name_Macintosh_E_Built_In_Video:
            dc.b    'Macintosh E Built-In Video',0
            CNOP    0,2
sRsrc_BdApollo:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_F_Built_In_Video
            OSLstEntry  sRsrcIcon,BdApollo_Icon
            DatLstEntry boardId,$38
            OSLstEntry  vendorInfo,VendorInfoRec
            OSLstEntry  sRsrcVidNames,BdApollo_VidNames
            EndLstEntry
Name_Macintosh_F_Built_In_Video:
            dc.b    'Macintosh F Built-In Video',0
            CNOP    0,2
sRsrc_BdZydeco:
            OSLstEntry  sRsrcType,Type_catBoard_0_0_0
            OSLstEntry  sRsrcName,Name_Macintosh_G_Built_In_Video
            OSLstEntry  sRsrcIcon,BdTIM_Icon
            DatLstEntry boardId,$35
            OSLstEntry  vendorInfo,VendorInfoRec
            OSLstEntry  sRsrcVidNames,BdZydeco_VidNames
            EndLstEntry
Name_Macintosh_G_Built_In_Video:
            dc.b    'Macintosh G Built-In Video',0
            CNOP    0,2
BdEclipse_VidNames:
            OSLstEntry  $C0,BdEclipse_VidNames_xC0
            OSLstEntry  $C1,BdEclipse_VidNames_xC0
            OSLstEntry  $C2,BdEclipse_VidNames_xC2
            OSLstEntry  $C3,BdEclipse_VidNames_xC2
            OSLstEntry  $C4,BdEclipse_VidNames_xC4
            OSLstEntry  $C5,BdEclipse_VidNames_xC4
            OSLstEntry  $C6,BdEclipse_VidNames_xC6
            OSLstEntry  $C7,BdEclipse_VidNames_xC6
            OSLstEntry  $C8,BdEclipse_VidNames_xC8
            OSLstEntry  $C9,BdEclipse_VidNames_xC8
            OSLstEntry  $CA,BdEclipse_VidNames_xCA
            OSLstEntry  $CB,BdEclipse_VidNames_xCA
            OSLstEntry  $CC,BdEclipse_VidNames_xCC
            OSLstEntry  $CD,BdEclipse_VidNames_xCC
            OSLstEntry  $CE,BdEclipse_VidNames_xCE
            OSLstEntry  $CF,BdEclipse_VidNames_xCE
            OSLstEntry  $D0,BdEclipse_VidNames_xD0
            OSLstEntry  $D1,BdEclipse_VidNames_xD0
            OSLstEntry  $D2,BdEclipse_VidNames_xD2
            OSLstEntry  $D3,BdEclipse_VidNames_xD2
            OSLstEntry  $D4,BdEclipse_VidNames_xD4
            OSLstEntry  $D5,BdEclipse_VidNames_xD4
            OSLstEntry  $D6,BdEclipse_VidNames_xD6
            OSLstEntry  $D7,BdEclipse_VidNames_xD6
            OSLstEntry  $D9,BdEclipse_VidNames_xD9
            OSLstEntry  $DB,BdEclipse_VidNames_xDB
            OSLstEntry  $DD,BdEclipse_VidNames_xDD
            OSLstEntry  $DF,BdEclipse_VidNames_xDF
            OSLstEntry  $EA,BdEclipse_VidNames_xEA
            OSLstEntry  $EB,BdEclipse_VidNames_xEA
            OSLstEntry  $ED,BdEclipse_VidNames_xCC
            OSLstEntry  $EF,BdEclipse_VidNames_xCE
            EndLstEntry
BdEclipse_VidNames_xC0:
            dc.l    BdEclipse_VidNames_xC0_End-BdEclipse_VidNames_xC0
            dc.w    $0080,$4D61,$6369,$6E74,$6F73,$6820,$506F,$7274
            dc.w    $7261,$6974,$2044,$6973,$706C,$6179,$0000
BdEclipse_VidNames_xC0_End:
BdEclipse_VidNames_xC2:
            dc.l    BdEclipse_VidNames_xC2_End-BdEclipse_VidNames_xC2
            dc.w    $0081,$4D61,$6369,$6E74,$6F73,$6820,$5247,$4220
            dc.w    $4469,$7370,$6C61,$7900
BdEclipse_VidNames_xC2_End:
BdEclipse_VidNames_xC4:
            dc.l    BdEclipse_VidNames_xC4_End-BdEclipse_VidNames_xC4
            dc.w    $0082,$4D61,$6369,$6E74,$6F73,$6820,$5477,$6F2D
            dc.w    $5061,$6765,$2044,$6973,$706C,$6179,$0000
BdEclipse_VidNames_xC4_End:
BdEclipse_VidNames_xC6:
            dc.l    BdEclipse_VidNames_xC6_End-BdEclipse_VidNames_xC6
            dc.w    $0083,$4D61,$6369,$6E74,$6F73,$6820,$3136,$D320
            dc.w    $436F,$6C6F,$7220,$4469,$7370,$6C61,$7900
BdEclipse_VidNames_xC6_End:
BdEclipse_VidNames_xC8:
            dc.l    BdEclipse_VidNames_xC8_End-BdEclipse_VidNames_xC8
            dc.w    $0085,$4D61,$6369,$6E74,$6F73,$6820,$4869,$2D52
            dc.w    $6573,$2044,$6973,$706C,$6179,$0000
BdEclipse_VidNames_xC8_End:
BdEclipse_VidNames_xCA:
            dc.l    BdEclipse_VidNames_xCA_End-BdEclipse_VidNames_xCA
            dc.w    $0086,$3634,$3078,$3438,$3020,$5647,$4100
BdEclipse_VidNames_xCA_End:
BdEclipse_VidNames_xEA:
            dc.l    BdEclipse_VidNames_xEA_End-BdEclipse_VidNames_xEA
            dc.w    $0087,$3830,$3078,$3630,$3020,$5375,$7065,$7256
            dc.w    $4741,$0000
BdEclipse_VidNames_xEA_End:
BdEclipse_VidNames_xCC:
            dc.l    BdEclipse_VidNames_xCC_End-BdEclipse_VidNames_xCC
            dc.w    $0088,$5247,$4220,$506F,$7274,$7261,$6974,$2044
            dc.w    $6973,$706C,$6179,$0000
BdEclipse_VidNames_xCC_End:
BdEclipse_VidNames_xCE:
            dc.l    BdEclipse_VidNames_xCE_End-BdEclipse_VidNames_xCE
            dc.w    $0089,$4D61,$6369,$6E74,$6F73,$6820,$3231,$D320
            dc.w    $436F,$6C6F,$7220,$4469,$7370,$6C61,$7900
BdEclipse_VidNames_xCE_End:
BdEclipse_VidNames_xD0:
            dc.l    BdEclipse_VidNames_xD0_End-BdEclipse_VidNames_xD0
            dc.w    $008A,$3531,$3278,$3338,$3420,$4E54,$5343,$0000
BdEclipse_VidNames_xD0_End:
BdEclipse_VidNames_xD2:
            dc.l    BdEclipse_VidNames_xD2_End-BdEclipse_VidNames_xD2
            dc.w    $008B,$3634,$3078,$3438,$3020,$4E54,$5343,$0000
BdEclipse_VidNames_xD2_End:
BdEclipse_VidNames_xD4:
            dc.l    BdEclipse_VidNames_xD4_End-BdEclipse_VidNames_xD4
            dc.w    $008C,$3634,$3078,$3438,$3020,$5041,$4C00
BdEclipse_VidNames_xD4_End:
BdEclipse_VidNames_xD6:
            dc.l    BdEclipse_VidNames_xD6_End-BdEclipse_VidNames_xD6
            dc.w    $008D,$3736,$3878,$3537,$3620,$5041,$4C00
BdEclipse_VidNames_xD6_End:
BdEclipse_VidNames_xD9:
            dc.l    BdEclipse_VidNames_xD9_End-BdEclipse_VidNames_xD9
            dc.w    $008E,$3531,$3278,$3338,$3420,$4E54,$5343,$2043
            dc.w    $6F6E,$766F,$6C76,$6564,$0000
BdEclipse_VidNames_xD9_End:
BdEclipse_VidNames_xDB:
            dc.l    BdEclipse_VidNames_xDB_End-BdEclipse_VidNames_xDB
            dc.w    $008F,$3634,$3078,$3438,$3020,$4E54,$5343,$2043
            dc.w    $6F6E,$766F,$6C76,$6564,$0000
BdEclipse_VidNames_xDB_End:
BdEclipse_VidNames_xDD:
            dc.l    BdEclipse_VidNames_xDD_End-BdEclipse_VidNames_xDD
            dc.w    $0090,$3634,$3078,$3438,$3020,$5041,$4C20,$436F
            dc.w    $6E76,$6F6C,$7665,$6400
BdEclipse_VidNames_xDD_End:
BdEclipse_VidNames_xDF:
            dc.l    BdEclipse_VidNames_xDF_End-BdEclipse_VidNames_xDF
            dc.w    $0091,$3736,$3878,$3537,$3620,$5041,$4C20,$436F
            dc.w    $6E76,$6F6C,$7665,$6400
BdEclipse_VidNames_xDF_End:
BdTIM_VidNames:
            OSLstEntry  $E0,BdTIM_VidNames_xE0
            EndLstEntry
BdApollo_VidNames:
            OSLstEntry  $E1,BdApollo_VidNames_xE1
            EndLstEntry
BdZydeco_VidNames:
            OSLstEntry  $E2,BdTIM_VidNames_xE0
            EndLstEntry
BdTIM_VidNames_xE0:
            dc.l    BdTIM_VidNames_xE0_End-BdTIM_VidNames_xE0
            dc.w    $0080,$4D61,$6369,$6E74,$6F73,$6820,$4C43,$4420
            dc.w    $4469,$7370,$6C61,$7900
BdTIM_VidNames_xE0_End:
BdApollo_VidNames_xE1:
            dc.l    BdApollo_VidNames_xE1_End-BdApollo_VidNames_xE1
            dc.w    $0080,$4D61,$6369,$6E74,$6F73,$6820,$4469,$7370
            dc.w    $6C61,$7900
BdApollo_VidNames_xE1_End:
Type_catBoard_0_0_0:
            dc.w    catBoard,0,0,0         ; category, type, driver sw, driver hw
VendorInfoRec:
            OSLstEntry  vendorId,VendorVendorId
            OSLstEntry  revLevel,VendorRevLevel
            OSLstEntry  partNum,VendorPartNum
            OSLstEntry  Date,VendorDate
            EndLstEntry
VendorVendorId:
            dc.b    'Apple Computer, Inc.',0
            CNOP    0,4
VendorRevLevel:
            dc.b    'Macintosh CPU Family 3.0',0
            CNOP    0,4
VendorPartNum:
            dc.b    '341S0871/341S0872',0
            CNOP    0,4
VendorDate:
            dc.b    '19-Jul-91',0
sRsrc_CPUMac030:
            OSLstEntry  sRsrcType,Type_catCPU_4_0_18
            OSLstEntry  sRsrcName,Name_CPU_68030___MacIIFamily
            OSLstEntry  MajRAMSp,CPUMac030_MajRAMSp
            OSLstEntry  MinROMSp,CPUMac030_MinROMSp
            EndLstEntry
sRsrc_CPUMac040:
            OSLstEntry  sRsrcType,Type_catCPU_5_0_18
            OSLstEntry  sRsrcName,Name_CPU_68040
            OSLstEntry  MajRAMSp,CPUMac030_MajRAMSp
            OSLstEntry  MinROMSp,CPUMac030_MinROMSp
            EndLstEntry
Type_catCPU_4_0_18:
            dc.w    catCPU,4,0,$18         ; category, type, driver sw, driver hw
Type_catCPU_5_0_18:
            dc.w    catCPU,5,0,$18         ; category, type, driver sw, driver hw
Name_CPU_68030___MacIIFamily:
            dc.b    'CPU_68030_',$5C,'_MacIIFamily',0
Name_CPU_68040:
            dc.b    'CPU_68040',0
CPUMac030_MajRAMSp:
            dc.l    $00000000,$3FFFFFFF
CPUMac030_MinROMSp:
            dc.l    $F0800000,$F0FFFFFF
sRsrc_VidRbvHRa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvHRa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  oneBitMode,VidRbvHRa_Mode80
            OSLstEntry  twoBitMode,VidRbvHRa_Mode81
            OSLstEntry  fourBitMode,VidRbvHRa_Mode82
            OSLstEntry  eightBitMode,VidRbvHRa_Mode83
            EndLstEntry
sRsrc_VidRbvHRb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvHRb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  oneBitMode,VidRbvHRa_Mode80
            OSLstEntry  twoBitMode,VidRbvHRa_Mode81
            OSLstEntry  fourBitMode,VidRbvHRa_Mode82
            EndLstEntry
sRsrc_VidRbvHRc:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvHRc_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  oneBitMode,VidRbvHRa_Mode80
            OSLstEntry  twoBitMode,VidRbvHRa_Mode81
            EndLstEntry
sRsrc_VidRbvHRd:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvHRd_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  oneBitMode,VidRbvHRa_Mode80
            EndLstEntry
sRsrc_VidRbvFPa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvFPa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_FP
            OSLstEntry  oneBitMode,VidRbvFPa_Mode80
            OSLstEntry  twoBitMode,VidRbvFPa_Mode81
            OSLstEntry  fourBitMode,VidRbvFPa_Mode82
            EndLstEntry
sRsrc_VidRbvFPb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvFPb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_FP
            OSLstEntry  oneBitMode,VidRbvFPa_Mode80
            OSLstEntry  twoBitMode,VidRbvFPa_Mode81
            EndLstEntry
sRsrc_VidRbvFPc:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvFPc_MinorLength
            OSLstEntry  sGammaDir,GammaDir_FP
            OSLstEntry  oneBitMode,VidRbvFPa_Mode80
            EndLstEntry
sRsrc_VidRbvGSa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvGSa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,VidRbvGSa_Mode80
            OSLstEntry  twoBitMode,VidRbvGSa_Mode81
            OSLstEntry  fourBitMode,VidRbvGSa_Mode82
            OSLstEntry  eightBitMode,VidRbvGSa_Mode83
            EndLstEntry
sRsrc_VidRbvGSb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvGSb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,VidRbvGSa_Mode80
            OSLstEntry  twoBitMode,VidRbvGSa_Mode81
            OSLstEntry  fourBitMode,VidRbvGSa_Mode82
            EndLstEntry
sRsrc_VidRbvGSc:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvGSc_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,VidRbvGSa_Mode80
            OSLstEntry  twoBitMode,VidRbvGSa_Mode81
            EndLstEntry
sRsrc_VidRbvGSd:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvGSd_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,VidRbvGSa_Mode80
            EndLstEntry
sRsrc_VidRbvSEa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvSEa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,VidRbvSEa_Mode80
            OSLstEntry  twoBitMode,VidRbvSEa_Mode81
            OSLstEntry  fourBitMode,VidRbvSEa_Mode82
            OSLstEntry  eightBitMode,VidRbvSEa_Mode83
            EndLstEntry
sRsrc_VidRbvSEb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvSEb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,VidRbvSEa_Mode80
            OSLstEntry  twoBitMode,VidRbvSEa_Mode81
            OSLstEntry  fourBitMode,VidRbvSEa_Mode82
            EndLstEntry
sRsrc_VidRbvSEc:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvSEc_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,VidRbvSEa_Mode80
            OSLstEntry  twoBitMode,VidRbvSEa_Mode81
            EndLstEntry
sRsrc_VidRbvSEd:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_18
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_RBV1
            OSLstEntry  sRsrcDrvrDir,VidRbvFPa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvSEd_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,VidRbvSEa_Mode80
            EndLstEntry
sRsrc_Vid_V8_GSa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1A
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_V8
            OSLstEntry  sRsrcDrvrDir,Vid_V8_GSa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_V8_GSa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,Vid_V8_GSa_Mode80
            OSLstEntry  twoBitMode,Vid_V8_GSa_Mode81
            OSLstEntry  fourBitMode,Vid_V8_GSa_Mode82
            OSLstEntry  eightBitMode,Vid_V8_GSa_Mode83
            OSLstEntry  sixteenBitMode,Vid_V8_GSa_Mode84
            EndLstEntry
sRsrc_Vid_V8_GSb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1A
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_V8
            OSLstEntry  sRsrcDrvrDir,Vid_V8_GSa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_V8_GSb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,Vid_V8_GSb_Mode80
            OSLstEntry  twoBitMode,Vid_V8_GSb_Mode81
            OSLstEntry  fourBitMode,Vid_V8_GSb_Mode82
            OSLstEntry  eightBitMode,Vid_V8_GSb_Mode83
            EndLstEntry
sRsrc_Vid_V8_A2Ema:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1A
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_V8
            OSLstEntry  sRsrcDrvrDir,Vid_V8_GSa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_V8_A2Ema_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,Vid_V8_A2Ema_Mode80
            OSLstEntry  twoBitMode,Vid_V8_A2Ema_Mode81
            OSLstEntry  fourBitMode,Vid_V8_A2Ema_Mode82
            OSLstEntry  eightBitMode,Vid_V8_A2Ema_Mode83
            EndLstEntry
sRsrc_Vid_V8_A2Emb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1A
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_V8
            OSLstEntry  sRsrcDrvrDir,Vid_V8_GSa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_V8_A2Emb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  oneBitMode,Vid_V8_A2Emb_Mode80
            OSLstEntry  twoBitMode,Vid_V8_A2Emb_Mode81
            OSLstEntry  fourBitMode,Vid_V8_A2Emb_Mode82
            EndLstEntry
sRsrc_Vid_V8_HRa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1A
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_V8
            OSLstEntry  sRsrcDrvrDir,Vid_V8_GSa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_V8_HRa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  oneBitMode,Vid_V8_VGAa_Mode80
            OSLstEntry  twoBitMode,Vid_V8_VGAa_Mode81
            OSLstEntry  fourBitMode,Vid_V8_VGAa_Mode82
            OSLstEntry  eightBitMode,Vid_V8_VGAa_Mode83
            EndLstEntry
sRsrc_Vid_V8_HRb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1A
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_V8
            OSLstEntry  sRsrcDrvrDir,Vid_V8_GSa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_V8_HRb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  oneBitMode,Vid_V8_VGAb_Mode80
            OSLstEntry  twoBitMode,Vid_V8_VGAb_Mode81
            OSLstEntry  fourBitMode,Vid_V8_VGAb_Mode82
            EndLstEntry
sRsrc_Vid_V8_xB6:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1A
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_V8
            OSLstEntry  sRsrcDrvrDir,Vid_V8_GSa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,VidRbvHRb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  oneBitMode,VidRbvHRa_Mode80
            EndLstEntry
sRsrc_Vid_V8_VGAa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1A
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_V8
            OSLstEntry  sRsrcDrvrDir,Vid_V8_GSa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_V8_VGAa_MinorLength
            OSLstEntry  oneBitMode,Vid_V8_VGAa_Mode80
            OSLstEntry  twoBitMode,Vid_V8_VGAa_Mode81
            OSLstEntry  fourBitMode,Vid_V8_VGAa_Mode82
            OSLstEntry  eightBitMode,Vid_V8_VGAa_Mode83
            EndLstEntry
sRsrc_Vid_V8_VGAb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1A
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_V8
            OSLstEntry  sRsrcDrvrDir,Vid_V8_GSa_DrvrDir
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_V8_VGAb_MinorLength
            OSLstEntry  oneBitMode,Vid_V8_VGAb_Mode80
            OSLstEntry  twoBitMode,Vid_V8_VGAb_Mode81
            OSLstEntry  fourBitMode,Vid_V8_VGAb_Mode82
            EndLstEntry
sRsrc_Vid_DAFB_FPa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_FPa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_FP
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_FPa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_FPa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_FPa_Mode82
            EndLstEntry
sRsrc_Vid_DAFB_FPb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_FPb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_FP
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_FPa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_FPa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_FPa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_FPb_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_2Pa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_2Pa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_FP
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_2Pa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_2Pa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_2Pa_Mode82
            EndLstEntry
sRsrc_Vid_DAFB_2Pb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_2Pb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_FP
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_2Pa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_2Pa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_2Pa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_2Pb_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_LPa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_LPa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_LP
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_LPa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_LPa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_LPa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_LPa_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_LPb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_LPb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_LP
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_LPa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_LPa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_LPa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_LPa_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_LPb_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_GSa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_GSa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_GSa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_GSa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_GSa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_GSa_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_GSb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_GSb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_GS
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_GSa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_GSa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_GSa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_GSa_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_GSb_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_HRa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_HRa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_HRa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_HRa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_HRa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_HRa_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_HRb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_HRb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_HRa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_HRa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_HRa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_HRa_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_HRb_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_VGAa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_VGAa_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_VGAa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_VGAa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_VGAa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_VGAa_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_VGAb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_VGAb_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_VGAa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_VGAa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_VGAa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_VGAa_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_VGAb_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_xEA:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_xEA_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_xEA_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_xEA_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_xEA_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_xEA_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_xEB:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_xEB_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_xEA_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_xEA_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_xEA_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_xEA_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_xEB_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_RGBFPa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_FPa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_FPa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_FPa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_FPa_Mode82
            EndLstEntry
sRsrc_Vid_DAFB_RGBFPb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_FPb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_FPa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_FPa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_FPa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_FPb_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_RGBFPbx:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_RGBFPbx_MinorLength
            OSLstEntry  sGammaDir,GammaDir_HR
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_FPa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_FPa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_FPa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_FPb_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_RGBFPbx_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_RGB2Pa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_2Pa_MinorLength
            OSLstEntry  sGammaDir,GammaDir_LP
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_2Pa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_2Pa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_2Pa_Mode82
            EndLstEntry
sRsrc_Vid_DAFB_RGB2Pb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_2Pb_MinorLength
            OSLstEntry  sGammaDir,GammaDir_LP
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_2Pa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_2Pa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_2Pa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_2Pb_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_RGB2Pbx:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_RGB2Pbx_MinorLength
            OSLstEntry  sGammaDir,GammaDir_LP
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_2Pa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_2Pa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_2Pa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_2Pb_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_RGB2Pbx_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_NTSCSTa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_NTSCSTa_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_NTSCSTa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_NTSCSTa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_NTSCSTa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_NTSCSTa_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_NTSCSTb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_NTSCSTb_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_NTSCSTa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_NTSCSTa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_NTSCSTa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_NTSCSTa_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_NTSCSTb_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_NTSCconvST:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_NTSCconvST_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_NTSCSTa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_NTSCSTa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_NTSCSTa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_NTSCSTa_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_NTSCFFa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_NTSCFFa_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_NTSCFFa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_NTSCFFa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_NTSCFFa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_NTSCFFa_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_NTSCFFb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_NTSCFFb_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_NTSCFFa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_NTSCFFa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_NTSCFFa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_NTSCFFa_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_NTSCFFb_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_NTSCconvFF:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_NTSCconvFF_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_NTSCFFa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_NTSCFFa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_NTSCFFa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_NTSCFFa_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_PALSTa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_PALSTa_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_PALSTa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_PALSTa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_PALSTa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_PALSTa_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_PALSTb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_PALSTb_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_PALSTa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_PALSTa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_PALSTa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_PALSTa_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_PALSTb_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_PALconvST:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_PALconvST_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_PALconvST_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_PALconvST_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_PALconvST_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_PALconvST_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_PALFFa:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_PALFFa_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_PALFFa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_PALFFa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_PALFFa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_PALFFa_Mode83
            EndLstEntry
sRsrc_Vid_DAFB_PALFFb:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_PALFFb_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_PALFFa_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_PALFFa_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_PALFFa_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_PALFFa_Mode83
            OSLstEntry  sixteenBitMode,Vid_DAFB_PALFFb_Mode84
            EndLstEntry
sRsrc_Vid_DAFB_PALconvFF:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1C
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DAFB
            OSLstEntry  sRsrcDrvrDir,Vid_DAFB_FPa_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_DAFB_PALconvFF_MinorLength
            OSLstEntry  sVidParmDir,Vid_DAFB_FPa_VidParmDir
            OSLstEntry  oneBitMode,Vid_DAFB_PALconvFF_Mode80
            OSLstEntry  twoBitMode,Vid_DAFB_PALconvFF_Mode81
            OSLstEntry  fourBitMode,Vid_DAFB_PALconvFF_Mode82
            OSLstEntry  eightBitMode,Vid_DAFB_PALconvFF_Mode83
            EndLstEntry
sRsrc_Vid_Tim_LCD:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1B
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_TIM
            OSLstEntry  sRsrcDrvrDir,Vid_Tim_LCD_DrvrDir
            DatLstEntry sRsrcFlags,2
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_Tim_LCD_MinorLength
            DatLstEntry sVidAttributes,1
            OSLstEntry  oneBitMode,Vid_Tim_LCD_Mode80
            EndLstEntry
sRsrc_Vid_Apollo:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_21
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_Apollo
            OSLstEntry  sRsrcDrvrDir,Vid_Apollo_DrvrDir
            DatLstEntry sRsrcFlags,2
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_Apollo_MinorLength
            OSLstEntry  oneBitMode,Vid_Apollo_Mode80
            EndLstEntry
sRsrc_Vid_GSC_LCD:
            OSLstEntry  sRsrcType,Type_catDisplay_1_1_1E
            OSLstEntry  sRsrcName,Name_Display_Video_Apple_DBLite
            OSLstEntry  sRsrcDrvrDir,Vid_GSC_LCD_DrvrDir
            DatLstEntry sRsrcFlags,6
            DatLstEntry sRsrcHWDevId,1
            OSLstEntry  minorBaseOS,VidRbvFPa_MinorBase
            OSLstEntry  minorLength,Vid_Tim_LCD_MinorLength
            DatLstEntry sVidAttributes,1
            OSLstEntry  oneBitMode,Vid_Tim_LCD_Mode80
            EndLstEntry
sRsrc_Sonic:
            OSLstEntry  sRsrcType,Type_catNetwork_1_1_110
            OSLstEntry  sRsrcName,Name_Network_Ethernet_Apple_Sonic
            OSLstEntry  sRsrcDrvrDir,Sonic_DrvrDir
            DatLstEntry sRsrcFlags,0
            DatLstEntry sRsrcHWDevId,1
            EndLstEntry
sRsrc_DoubleExposure:
            OSLstEntry  sRsrcType,Type_catCPU_15_1_1
            OSLstEntry  sRsrcName,Name_CPU_AppleII_AppleIIe_FeatureCard
            DatLstEntry CPU_FlagsID,$8007
            EndLstEntry
Type_catDisplay_1_1_18:
            dc.w    catDisplay,1,1,$18         ; category, type, driver sw, driver hw
Type_catDisplay_1_1_1A:
            dc.w    catDisplay,1,1,$1A         ; category, type, driver sw, driver hw
Type_catDisplay_1_1_1B:
            dc.w    catDisplay,1,1,$1B         ; category, type, driver sw, driver hw
Type_catDisplay_1_1_1C:
            dc.w    catDisplay,1,1,$1C         ; category, type, driver sw, driver hw
Type_catDisplay_1_1_21:
            dc.w    catDisplay,1,1,$21         ; category, type, driver sw, driver hw
Type_catDisplay_1_1_1E:
            dc.w    catDisplay,1,1,$1E         ; category, type, driver sw, driver hw
Type_catNetwork_1_1_110:
            dc.w    catNetwork,1,1,$110         ; category, type, driver sw, driver hw
Type_catCPU_15_1_1:
            dc.w    catCPU,$15,1,1         ; category, type, driver sw, driver hw
Name_Display_Video_Apple_RBV1:
            dc.b    'Display_Video_Apple_RBV1',0
            CNOP    0,4
Name_Display_Video_Apple_V8:
            dc.b    'Display_Video_Apple_V8',0
            CNOP    0,2
Name_Display_Video_Apple_TIM:
            dc.b    'Display_Video_Apple_TIM',0
Name_Display_Video_Apple_DAFB:
            dc.b    'Display_Video_Apple_DAFB',0
            CNOP    0,4
Name_Display_Video_Apple_Apollo:
            dc.b    'Display_Video_Apple_Apollo',0
            CNOP    0,2
Name_Display_Video_Apple_DBLite:
            dc.b    'Display_Video_Apple_DBLite',0
            CNOP    0,2
Name_Network_Ethernet_Apple_Sonic:
            dc.b    'Network_Ethernet_Apple_Sonic',0
            CNOP    0,4
Name_CPU_AppleII_AppleIIe_FeatureCard:
            dc.b    'CPU_AppleII_AppleIIe_FeatureCard',0
            CNOP    0,2
BdEclipse_Icon:
            dc.l    $3FFFE000,$40001000,$4FFF9000,$50005000
            dc.l    $55505000,$50005000,$55005000,$50007FFC
            dc.l    $54004002,$50004FF2,$5000500A,$5000554A
            dc.l    $4FFFD00A,$4000550A,$3FFFD00A,$0800540A
            dc.l    $3BFF500A,$2000540A,$3FFFD00A,$0000500A
            dc.l    $3FFE500A,$40014FF2,$4FF94002,$50053FFC
            dc.l    $55050810,$50057BDE,$54054002,$50057FFE
            dc.l    $50050000,$4FF90000,$40010000,$3FFE0000
BdTIM_Icon:
            dc.l    $00000000,$00000000,$00000000,$00000000
            dc.l    $00000000,$00000000,$00000000,$00000000
            dc.l    $00000000,$00000000,$00000000,$00000000
            dc.l    $00000000,$00000002,$00000005,$00000009
            dc.l    $00000012,$00000024,$00000048,$00000090
            dc.l    $00000120,$00000240,$00000480,$00000900
            dc.l    $00000E00,$00001C00,$00DB7E00,$01FFC200
            dc.l    $7F004200,$803F4200,$80004200,$FFFFFC00
BdApollo_Icon:
            dc.l    $00000000,$07FFFFE0,$08000010,$08000010
            dc.l    $08FFFF10,$09000090,$09555090,$09000090
            dc.l    $09550090,$09000090,$09500090,$09000090
            dc.l    $09500090,$09000090,$09540090,$09000090
            dc.l    $09000090,$08FFFF10,$08000010,$08000010
            dc.l    $08000010,$08000010,$0800FF10,$08000010
            dc.l    $08000010,$08000010,$08000010,$07FFFFE0
            dc.l    $04000020,$04000020,$04000020,$07FFFFE0
VidRbvFPa_DrvrDir:
            OSLstEntry  sMacOS68020,sRBVDrvrDir
            EndLstEntry
Vid_V8_GSa_DrvrDir:
            OSLstEntry  sMacOS68020,sV8DrvrDir
            EndLstEntry
Vid_DAFB_FPa_DrvrDir:
            OSLstEntry  sMacOS68020,sDAFBDrvrDir
            EndLstEntry
Vid_Tim_LCD_DrvrDir:
            OSLstEntry  sMacOS68020,sTimDrvrDir
            EndLstEntry
Vid_Apollo_DrvrDir:
            OSLstEntry  sMacOS68020,sApolloDrvrDir
            EndLstEntry
Vid_GSC_LCD_DrvrDir:
            OSLstEntry  sMacOS68020,sGSCDrvrDir
            EndLstEntry
Sonic_DrvrDir:
            OSLstEntry  sMacOS68020,sSonicDrvrDir
            EndLstEntry
VidRbvFPa_MinorBase:
            dc.l    $00000000
VidRbvHRa_MinorLength:
            dc.l    $0004B000
VidRbvHRb_MinorLength:
            dc.l    $00009600
VidRbvHRc_MinorLength:
            dc.l    $00025800
VidRbvHRd_MinorLength:
            dc.l    $00012C00
VidRbvFPa_MinorLength:
            dc.l    $00043F80
VidRbvFPb_MinorLength:
            dc.l    $00010FE0
VidRbvFPc_MinorLength:
            dc.l    $00021FC0
VidRbvSEa_MinorLength:
            dc.l    $0002AC00
VidRbvSEb_MinorLength:
            dc.l    $00005580
VidRbvSEc_MinorLength:
            dc.l    $00015600
VidRbvSEd_MinorLength:
            dc.l    $0000AB00
VidRbvGSa_MinorLength:
            dc.l    $00030000
VidRbvGSb_MinorLength:
            dc.l    $00006000
VidRbvGSc_MinorLength:
            dc.l    $00018000
VidRbvGSd_MinorLength:
            dc.l    $0000C000
Vid_V8_HRa_MinorLength:
            dc.l    $00078000
Vid_V8_HRb_MinorLength:
            dc.l    $0003C000
Vid_V8_GSa_MinorLength:
            dc.l    $00060000
Vid_V8_GSb_MinorLength:
            dc.l    $00030000
Vid_V8_VGAa_MinorLength:
            dc.l    $00078000
Vid_V8_VGAb_MinorLength:
            dc.l    $0003C000
Vid_V8_A2Ema_MinorLength:
            dc.l    $00060000
Vid_V8_A2Emb_MinorLength:
            dc.l    $00030000
Vid_DAFB_FPa_MinorLength:
            dc.l    $0006CC00
Vid_DAFB_FPb_MinorLength:
            dc.l    $000D9800
Vid_DAFB_RGBFPbx_MinorLength:
            dc.l    $001B3000
Vid_DAFB_2Pa_MinorLength:
            dc.l    $0007A580
Vid_DAFB_2Pb_MinorLength:
            dc.l    $000F4B00
Vid_DAFB_RGB2Pbx_MinorLength:
            dc.l    $001E9600
Vid_DAFB_LPa_MinorLength:
            dc.l    $0007EC00
Vid_DAFB_LPb_MinorLength:
            dc.l    $001FB000
Vid_DAFB_GSa_MinorLength:
            dc.l    $00060000
Vid_DAFB_GSb_MinorLength:
            dc.l    $000C0000
Vid_DAFB_HRa_MinorLength:
            dc.l    $00078000
Vid_DAFB_HRb_MinorLength:
            dc.l    $001E0000
Vid_DAFB_VGAa_MinorLength:
            dc.l    $00078000
Vid_DAFB_VGAb_MinorLength:
            dc.l    $001E0000
Vid_DAFB_NTSCFFa_MinorLength:
            dc.l    $00078000
Vid_DAFB_NTSCFFb_MinorLength:
            dc.l    $001E0000
Vid_DAFB_NTSCconvFF_MinorLength:
            dc.l    $00078000
Vid_DAFB_NTSCSTa_MinorLength:
            dc.l    $00060000
Vid_DAFB_NTSCSTb_MinorLength:
            dc.l    $00180000
Vid_DAFB_NTSCconvST_MinorLength:
            dc.l    $00060000
Vid_DAFB_PALFFa_MinorLength:
            dc.l    $00075000
Vid_DAFB_PALFFb_MinorLength:
            dc.l    $001D4000
Vid_DAFB_PALconvFF_MinorLength:
            dc.l    $00090000
Vid_DAFB_PALSTa_MinorLength:
            dc.l    $00061800
Vid_DAFB_PALSTb_MinorLength:
            dc.l    $00186000
Vid_DAFB_PALconvST_MinorLength:
            dc.l    $00078000
Vid_DAFB_xEA_MinorLength:
            dc.l    $00079E00
Vid_DAFB_xEB_MinorLength:
            dc.l    $001E7800
Vid_Tim_LCD_MinorLength:
            dc.l    $00007D00
Vid_Apollo_MinorLength:
            dc.l    $00005580
