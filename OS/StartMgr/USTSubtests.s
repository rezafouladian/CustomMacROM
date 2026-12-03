USTTests:
            dc.l    1,USTMAINTEST-USTTests,.Name1-USTTests,0
            dc.l    2,SONIC_Test-USTTests,.Name2-USTTests,0
            dc.l    -1
            ds.b    12
.Name1:
            dc.b    'ROM based test',0
.Name2:
            dc.b    'SONIC Ethernet controller CTE Test',0

USTSubtests:
            dc.l    $80,MapRamDataTest-USTSubtests,.Name80-USTSubtests
            dc.l    0,0,0
            dc.l    $81,MapRamUniqTest-USTSubtests,.Name81-USTSubtests
            dc.l    0,0,0
            dc.l    $82,VramDataTest-USTSubtests,.Name82-USTSubtests
            dc.l    0,0,0
            dc.l    $83,VramAddrTest-USTSubtests,.Name83-USTSubtests
            dc.l    0,0,0
            dc.l    $84,SCCRegTest-USTSubtests,.Name84-USTSubtests
            dc.l    0,0,0
            dc.l    $85,SCCLoopTest-USTSubtests,.Name85-USTSubtests
            dc.l    0,0,0
            dc.l    $86,SCCTimerTest-USTSubtests,.Name86-USTSubtests
            dc.l    0,0,0
            dc.l    $87,VIATest-USTSubtests,.Name87-USTSubtests
            dc.l    0,0,0
            dc.l    $88,TestSCSI-USTSubtests,.Name88-USTSubtests
            dc.l    0,0,0
            dc.l    $89,TestASC-USTSubtests,.Name89-USTSubtests
            dc.l    0,0,0
            dc.l    $8A,PramTest-USTSubtests,.Name8A-USTSubtests
            dc.l    0,0,0
            dc.l    $8B,TestRBV-USTSubtests,.Name8B-USTSubtests
            dc.l    0,0,0
            dc.l    $8C,TestSWIM-USTSubtests,.Name8C-USTSubtests
            dc.l    0,0,0
            dc.l    $8D,Float_Test-USTSubtests,.Name8D-USTSubtests
            dc.l    0,0,0
            dc.l    $8E,TestPGC-USTSubtests,.Name8E-USTSubtests
            dc.l    0,0,0
            dc.l    $8F,FMCRegTest-USTSubtests,.Name8F-USTSubtests
            dc.l    0,0,0
            dc.l    $90,FMCCacheTest-USTSubtests,.Name90-USTSubtests
            dc.l    0,0,0
            dc.l    $91,OSSRegTest-USTSubtests,.Name91-USTSubtests
            dc.l    0,0,0
            dc.l    $92,OSSIntTest-USTSubtests,.Name92-USTSubtests
            dc.l    0,0,0
            dc.l    $93,RPUTest-USTSubtests,.Name93-USTSubtests
            dc.l    0,0,0
            dc.l    $94,EgretTest-USTSubtests,.Name94-USTSubtests
            dc.l    0,0,0
            dc.l    $95,TestSndInts-USTSubtests,.Name95-USTSubtests
            dc.l    0,0,0
            dc.l    $96,TestCLUT-USTSubtests,.Name96-USTSubtests
            dc.l    0,0,0
            dc.l    $97,TestVRAM-USTSubtests,.Name97-USTSubtests
            dc.l    0,0,0
            dc.l    $9A,TestC96-USTSubtests,.Name9A-USTSubtests
            dc.l    0,0,0
            dc.l    $9B,SONIC_BitMarch-USTSubtests,.Name9B-USTSubtests
            dc.l    0,$C,$2C
            dc.l    $9C,SONIC_CAMDMA-USTSubtests,.Name9C-USTSubtests
            dc.l    0,$1C,$18
            dc.l    $9D,SONIC_Loopback-USTSubtests,.Name9D-USTSubtests
            dc.l    0,$80,$2C
.Name80:
            dc.b    'Portable mapper RAM data',0
.Name81:
            dc.b    'Portable mapper RAM uniqueness',0
.Name82:
            dc.b    'Portable VRAM data',0
.Name83:
            dc.b    'Portable VRAM address',0
.Name84:
            dc.b    'Serial Communications Controller register',0
.Name85:
            dc.b    'Serial Communications Controller internal loopback',0
.Name86:
            dc.b    'Serial Communications Controller timer',0
.Name87:
            dc.b    'Versatile Interface Adapter',0
.Name88:
            dc.b    'SCSI chip register',0
.Name89:
            dc.b    'Sound chip register',0
.Name8A:
            dc.b    'Parameter RAM',0
.Name8B:
            dc.b    'RAM Based Video controller register',0
.Name8C:
            dc.b    'Floppy controller chip',0
.Name8D:
            dc.b    'Floating point unit',0
.Name8E:
            dc.b    'IIci type parity',0
.Name8F:
            dc.b    'Fast Memory Controller register',0
.Name90:
            dc.b    'Fast Memory Controller cache',0
.Name91:
            dc.b    'Operating System Support chip register',0
.Name92:
            dc.b    'Operating System Support chip interrupt',0
.Name93:
            dc.b    'IIfx type parity',0
.Name94:
            dc.b    'Apple Desktop Bus microcontroller self',0
.Name95:
            dc.b    'Sound interrupt',0
.Name96:
            dc.b    'Color lookup table',0
.Name97:
            dc.b    'Video RAM',0
.Name9A:
            dc.b    '53C96 Turbo SCSI chip',0
.Name9B:
            dc.b    'SONIC Ethernet register bitmarch',0
.Name9C:
            dc.b    'SONIC Ethernet on-chip DMA',0
.Name9D:
            dc.b    'SONIC Ethernet protocol loopback',0

USTCPUList:
            dc.w    $C
            dc.l    .CPUC-USTCPUList
            dc.w    $E
            dc.l    .CPUE-USTCPUList
            dc.w    $10
            dc.l    .CPU10-USTCPUList
            dc.w    $F
            dc.l    .CPUF-USTCPUList
            dc.w    $D
            dc.l    .CPUD-USTCPUList
            dc.w    $FD
            dc.l    .CPUFD-USTCPUList
.CPUC:
            dc.w    1,$84,$1D
            dc.w    1,$85,$1D
            dc.w    1,$86,$1D
            dc.w    1,$87,$1D
            dc.w    1,$88,$1D
            dc.w    1,$89,$1D
            dc.w    1,$8A,$1C
            dc.w    1,$8B,$1D
            dc.w    1,$8C,$1D
            dc.w    1,$8D,$1D
            dc.w    1,$94,$1C
            dc.w    1,$95,$1C
            dc.w    1,$96,$1D
            dc.w    $FFFF,$FFFF,0
.CPUE:
            dc.w    1,$84,$1D
            dc.w    1,$85,$1D
            dc.w    1,$86,$1D
            dc.w    1,$87,$1D
            dc.w    1,$89,$1D
            dc.w    1,$97,$1C
            dc.w    1,$95,$1C
            dc.w    1,$94,$1C
            dc.w    1,$8A,$1C
            dc.w    1,$9A,$1C
            dc.w    2,$9B,$1C
            dc.w    2,$9C,$1C
            dc.w    2,$9D,$1C
            dc.w    $FFFF,$FFFF,0
.CPU10:
            dc.w    1,$84,$1D
            dc.w    1,$85,$1D
            dc.w    1,$86,$1D
            dc.w    1,$87,$1D
            dc.w    1,$89,$1D
            dc.w    1,$8C,$1D
            dc.w    1,$97,$1C
            dc.w    1,$95,$1C
            dc.w    1,$8A,$1C
            dc.w    1,$9A,$1C
            dc.w    2,$9B,$1C
            dc.w    2,$9C,$1C
            dc.w    2,$9D,$1C
            dc.w    $FFFF,$FFFF,0
.CPUF:
            dc.w    1,$84,$1D
            dc.w    1,$85,$1D
            dc.w    1,$86,$1D
            dc.w    1,$87,$1D
            dc.w    1,$88,$1C
            dc.w    1,$89,$1D
            dc.w    1,$8D,$1D
            dc.w    1,$8C,$1D
            dc.w    1,$97,$1D
            dc.w    1,$95,$1C
            dc.w    1,$8A,$1C
            dc.w    $FFFF,$FFFF,0
.CPUD:
            dc.w    1,$84,$1D
            dc.w    1,$85,$1D
            dc.w    1,$86,$1D
            dc.w    1,$87,$1D
            dc.w    1,$88,$1D
            dc.w    1,$89,$1D
            dc.w    1,$8A,$1C
            dc.w    1,$8B,$1D
            dc.w    1,$8C,$1D
            dc.w    1,$8D,$1D
            dc.w    1,$94,$1C
            dc.w    1,$95,$1C
            dc.w    1,$96,$1D
            dc.w    1,$97,$1F
            dc.w    $FFFF,$FFFF,0
.CPUFD:
            dc.w    1,$84,$1D
            dc.w    1,$86,$1D
            dc.w    1,$85,$1D
            dc.w    1,$87,$1D
            dc.w    1,$88,$1D
            dc.w    1,$89,$1D
            dc.w    1,$8B,$1D
            dc.w    1,$8C,$1D
            dc.w    1,$8D,$1D
            dc.w    1,$8E,$1D
            dc.w    1,$80,$1C
            dc.w    1,$81,$1C
            dc.w    1,$82,$1C
            dc.w    1,$82,$1C
            dc.w    1,$8A,$1C
            dc.w    1,$94,$1C
            dc.w    1,$95,$1C
            dc.w    1,$96,$1C
            dc.w    1,$97,$1C
            dc.w    $FFFF,$FFFF,0
            ds.b    10
