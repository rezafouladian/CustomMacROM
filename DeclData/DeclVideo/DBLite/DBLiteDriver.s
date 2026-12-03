sGSCDrvrDir:
            dc.l    sSonicDrvrDir-sGSCDrvrDir        ; sBlock size of the driver
GSCDrvr:
            dc.w    $4C00                           ; dNeedLock|dStatEnable|dCtlEnable
            dc.w    0,0,0                           ; delay, event mask, menu
            dc.w    GSCVidOpen-GSCDrvr
            dc.w    0                               ; no prime
            dc.w    GSCVidCtl-GSCDrvr
            dc.w    GSCVidStatus-GSCDrvr
            dc.w    GSCVidClose-GSCDrvr
            dc.b    27,'.Display_Video_Apple_DBLite'
            dc.w    0                               ; driver version
GSCVidOpen:
            moveq   #$26,D0
            _ResrvMem sys
            moveq   #$26,D0
            _NewHandle sys,clear
            bne.w   .aDDCE
            move.l  A0,($14,A1)
            _HLock
            movea.l (A0),A3
            move.l  (A0),D0
            _StripAddress
            movea.l D0,A3
            move.l  ($2A,A1),(A3)
            lea     sub_408FDF9A.aDFCA,A0
            move.l  A0,($14,A3)
            lea     ($E,A3),A0
            move.l  #$65616461,(A0)
            _InsXTime
            bsr.w   sub_408FDE5C
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            move.b  ($29,A1),($32,A0)
            clr.b   ($33,A0)
            _sRsrcInfo
            bne.b   .aDDBE
            move.b  #$80,($32,A0)
            _sFindStruct
            bne.b   .aDDBE
            move.b  #2,($32,A0)
            _sGetBlock
            bne.b   .aDDBE
            movea.l (A0),A0
            move.w  (6,A0),(8,A3)
            lea     (8,A0),A0
            move.l  A0,(4,A3)
            lea     ($38,SP),SP
            move.w  #$80,($A,A3)
            moveq   #0,D0
.L1:
            rts
.aDDBE:
            lea     ($38,SP),SP
            lea     ($E,A3),A0
            _RmvTime
            movea.l ($14,A1),A0
            _DisposHandle
.aDDCE:
            moveq   #-$17,D0
            bra.b   .L1
GSCVidCtl:
            movem.l A0-A1,-(SP)
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            move.w  ($1A,A0),D0
            cmpi.w  #9,D0
            bhi.b   .L3
            move.w  .L2(PC,D0.w*2),D0
            jmp     .L2(PC,D0.w)
.L2:
            dc.w    .L6-.L2
            dc.w    .L4-.L2
            dc.w    .L7-.L2
            dc.w    .L3-.L2
            dc.w    .L3-.L2
            dc.w    .L8-.L2
            dc.w    .L3-.L2
            dc.w    .L9-.L2
            dc.w    .L3-.L2
            dc.w    .L3-.L2
.L3:
            moveq   #-$11,D0
            bra.b   .L5
.L4:
            moveq   #0,D0
.L5:
            movem.l (SP)+,A0-A1
            bra.w   GSCVidStatus.L16
.L6:
            move.w  #$80,(A2)
            move.w  #$80,($A,A3)
            clr.w   (6,A2)
            move.l  (A3),(8,A2)
            bsr.w   sub_408FDF9A
            bra.b   .L4
.L7:
            cmpi.w  #$80,(A2)
            bne.b   .L3
            tst.w   (6,A2)
            bne.b   .L3
            move.l  (A3),(8,A2)
            bra.b   .L4
.L8:
            tst.w   (6,A2)
            bne.b   .L3
            bsr.w   sub_408FDF9A
            bra.b   .L4
.L9:
            move.b  (A2),D0
            ext.w   D0
            move.w  D0,($24,A3)
            bne.b   .L10
            bsr.b   sub_408FDE5C
.L10:
            bra.b   .L4
sub_408FDE5C:
            move.l  A1,-(SP)
            lea     ($E,A3),A0
            move.l  #$FFFFBF0E,D0
            movea.l ($568).w,A1
            jsr     (A1)
            movea.l (SP)+,A1
            rts
GSCVidClose:
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            move.w  #$FFFF,($24,A3)
            lea     ($E,A3),A0
            _RmvTime
            movea.l (4,A3),A0
            _DisposPtr
            movea.l ($14,A1),A0
            _DisposHandle
            moveq   #0,D0
            rts
GSCVidStatus:
            movem.l A0-A1,-(SP)
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            move.w  ($1A,A0),D0
            cmpi.w  #9,D0
            bhi.b   .L2
            move.w  .L1(PC,D0.w*2),D0
            jmp     .L1(PC,D0.w)
.L1:
            dc.w    .L2-.L1
            dc.w    .L2-.L1
            dc.w    .L5-.L1
            dc.w    .L6-.L1
            dc.w    .L11-.L1
            dc.w    .L12-.L1
            dc.w    .L2-.L1
            dc.w    .L13-.L1
            dc.w    .L2-.L1
            dc.w    .L15-.L1
.L2:
            moveq   #-$12,D0
            bra.b   .L4
.L3:
            moveq   #0,D0
.L4:
            movem.l (SP)+,A0-A1
            bra.w   .L16
.L5:
            move.w  ($A,A3),(A2)
            clr.w   (6,A2)
            move.l  (A3),(8,A2)
            bra.b   .L3
.L6:
            move.l  (A2),D0
            beq.b   .L2
            _StripAddress
            move.l  D4,-(SP)
            move.w  (8,A3),D3
            move.w  (6,A2),D4
            bmi.b   .L10
            cmp.w   D3,D4
            bhi.b   .L10
            move.w  D4,D2
            movea.l D0,A0
            cmpi.w  #$FFFF,(4,A2)
            beq.b   .L8
            move.w  D4,D1
            add.w   (4,A2),D2
.L7:
            move.w  D2,(0,A0,D1.w*8)
            subq.w  #1,D2
            dbra    D1,.L7
.L8:
            move.w  (A0),D1
            cmp.w   D3,D1
            bhi.b   .L9
            movea.l (4,A3),A1
            lea     (0,A1,D1.w*8),A1
            move.w  (2,A1),(2,A0)
            move.w  (4,A1),(4,A0)
            move.w  (6,A1),(6,A0)
.L9:
            addq.w  #8,A0
            dbra    D4,.L8
            move.l  (SP)+,D4
            bra.b   .L3
.L10:
            move.l  (SP)+,D4
            bra.b   .L2
.L11:
            cmpi.w  #$80,(A2)
            bne.w   .L2
            move.w  #1,(6,A2)
            bra.w   .L3
.L12:
            move.w  (6,A2),D0
            bne.w   .L2
            move.l  (A3),(8,A2)
            bra.w   .L3
.L13:
            tst.w   ($24,A3)
            beq.b   .L14
            move.b  #1,(A2)
            bra.w   .L3
.L14:
            clr.b   (A2)
            bra.w   .L3
.L15:
            move.b  ($29,A1),(A2)
            bra.w   .L3
.L16:
            btst    #9,(6,A0)
            beq.b   .L17
            rts
.L17:
            move.l  JIODone,-(SP)
            rts
sub_408FDF9A:
            movem.l D0/D2-D3/A0-A1,-(SP)
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,-(SP)
            move.l  #$AAAAAAAA,D3
            movea.l (A3),A0
            move.w  #$18F,D0
.L1:
            move.w  #$13,D2
.L2:
            move.l  D3,(A0)+
            dbra    D2,.L2
            not.l   D3
            dbra    D0,.L1
            move.b  (SP)+,D0
            _SwapMMUMode
            movem.l (SP)+,D0/D2-D3/A0-A1
            rts
.aDFCA:
            move.l  A1,-(SP)
            clr.w   D0
            movea.l ($D28).w,A0
            jsr     (A0)
            movea.l (SP)+,A1
            tst.w   ($16,A1)
            bne.b   .L3
            movea.l A1,A0
            move.l  #$FFFFBF0E,D0
            movea.l ($568).w,A1
            jsr     (A1)
.L3:
            rts
