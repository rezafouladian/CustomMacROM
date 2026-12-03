sTimDrvrDir:
            dc.l    sApolloDrvrDir-sTimDrvrDir        ; sBlock size of the driver
TIMDrvr:
            dc.w    $5C00                           ; dNeedLock|dStatEnable|dCtlEnable|dNeedGoodBye
            dc.w    0,0,0                           ; delay, event mask, menu
            dc.w    TIMVidOpen-TIMDrvr
            dc.w    0                               ; no prime
            dc.w    TIMVidCtl-TIMDrvr
            dc.w    TIMVidStatus-TIMDrvr
            dc.w    TIMVidClose-TIMDrvr
            dc.b    24,'.Display_Video_Apple_TIM'
            CNOP    0,2
            dc.w    0                               ; driver version
.L1:
            dc.b    10,'.Backlight'
            dc.b    $00
TIMVidOpen:
            moveq   #$26,D0
            _ResrvMem sys
            moveq   #$26,D0
            _NewHandle sys,clear
            bne.w   .aD792
            move.l  A0,($14,A1)
            _HLock
            movea.l (A0),A3
            move.l  (A0),D0
            _StripAddress
            movea.l D0,A3
            move.l  ($2A,A1),(A3)
            lea     sub_408FD984.aD9B4,A0
            move.l  A0,($14,A3)
            lea     ($E,A3),A0
            move.l  #$65616461,(A0)
            _InsXTime
            bsr.w   sub_408FD82A
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            move.b  ($29,A1),($32,A0)
            clr.b   ($33,A0)
            _sRsrcInfo
            bne.b   .aD782
            move.b  #$80,($32,A0)
            _sFindStruct
            bne.b   .aD782
            move.b  #2,($32,A0)
            _sGetBlock
            bne.b   .aD782
            movea.l (A0),A0
            move.w  (6,A0),(8,A3)
            lea     (8,A0),A0
            move.l  A0,(4,A3)
            lea     ($38,SP),SP
            move.w  #$80,($A,A3)
            suba.w  #$32,SP
            movea.l SP,A0
            lea     TIMDrvr.L1,A1
            move.l  A1,($12,A0)
            _Open
            lea     ($32,SP),SP
            moveq   #0,D0
.L2:
            rts
.aD782:
            lea     ($38,SP),SP
            lea     ($E,A3),A0
            _RmvTime
            movea.l ($14,A1),A0
            _DisposHandle
.aD792:
            moveq   #-$17,D0
            bra.b   .L2
TIMVidCtl:
            movem.l A0-A1,-(SP)
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            move.w  ($1A,A0),D0
            addq.w  #1,D0
            cmpi.w  #$A,D0
            bhi.b   .L4
            move.w  .L3(PC,D0.w*2),D0
            jmp     .L3(PC,D0.w)
.L3:
            dc.w    .L7-.L3
            dc.w    .L8-.L3
            dc.w    .L5-.L3
            dc.w    .L9-.L3
            dc.w    .L4-.L3
            dc.w    .L4-.L3
            dc.w    .L10-.L3
            dc.w    .L4-.L3
            dc.w    .L11-.L3
            dc.w    .L4-.L3
            dc.w    .L4-.L3
.L4:
            moveq   #-$11,D0
            bra.b   .L6
.L5:
            moveq   #0,D0
.L6:
            movem.l (SP)+,A0-A1
            bra.w   TIMVidStatus.L17
.L7:
            bsr.w   TIMVidClose
            bra.b   .L5
.L8:
            move.w  #$80,(A2)
            move.w  #$80,($A,A3)
            clr.w   (6,A2)
            move.l  (A3),(8,A2)
            bsr.w   sub_408FD984
            bra.b   .L5
.L9:
            cmpi.w  #$80,(A2)
            bne.b   .L4
            tst.w   (6,A2)
            bne.b   .L4
            move.l  (A3),(8,A2)
            bra.b   .L5
.L10:
            tst.w   (6,A2)
            bne.b   .L4
            bsr.w   sub_408FD984
            bra.b   .L5
.L11:
            move.b  (A2),D0
            ext.w   D0
            move.w  D0,($24,A3)
            bne.b   .L12
            bsr.b   sub_408FD82A
.L12:
            bra.b   .L5
sub_408FD82A:
            move.l  A1,-(SP)
            lea     ($E,A3),A0
            move.l  #$FFFFBF0E,D0
            movea.l ($568).w,A1
            jsr     (A1)
            movea.l (SP)+,A1
            rts
TIMVidClose:
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            move.w  #1,($24,A3)
            lea     ($E,A3),A0
            _RmvTime
            suba.w  #$32,SP
            movea.l SP,A0
            lea     TIMDrvr.L1,A1
            move.l  A1,($12,A0)
            _Open
            bne.b   .L1
            _Close
.L1:
            lea     ($32,SP),SP
            bsr.w   sub_408FD984
            movea.l (4,A3),A0
            _DisposPtr
            movea.l ($14,A1),A0
            _DisposHandle
            moveq   #0,D0
            rts
TIMVidStatus:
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
            dc.w    .L3-.L2
            dc.w    .L3-.L2
            dc.w    .L6-.L2
            dc.w    .L7-.L2
            dc.w    .L12-.L2
            dc.w    .L13-.L2
            dc.w    .L3-.L2
            dc.w    .L14-.L2
            dc.w    .L3-.L2
            dc.w    .L16-.L2
.L3:
            moveq   #-$12,D0
            bra.b   .L5
.L4:
            moveq   #0,D0
.L5:
            movem.l (SP)+,A0-A1
            bra.w   .L17
.L6:
            move.w  ($A,A3),(A2)
            clr.w   (6,A2)
            move.l  (A3),(8,A2)
            bra.b   .L4
.L7:
            move.l  (A2),D0
            beq.b   .L3
            _StripAddress
            move.l  D4,-(SP)
            move.w  (8,A3),D3
            move.w  (6,A2),D4
            bmi.b   .L11
            cmp.w   D3,D4
            bhi.b   .L11
            move.w  D4,D2
            movea.l D0,A0
            cmpi.w  #$FFFF,(4,A2)
            beq.b   .L9
            move.w  D4,D1
            add.w   (4,A2),D2
.L8:
            move.w  D2,(0,A0,D1.w*8)
            subq.w  #1,D2
            dbra    D1,.L8
.L9:
            move.w  (A0),D1
            cmp.w   D3,D1
            bhi.b   .L10
            movea.l (4,A3),A1
            lea     (0,A1,D1.w*8),A1
            move.w  (2,A1),(2,A0)
            move.w  (4,A1),(4,A0)
            move.w  (6,A1),(6,A0)
.L10:
            addq.w  #8,A0
            dbra    D4,.L9
            move.l  (SP)+,D4
            bra.b   .L4
.L11:
            move.l  (SP)+,D4
            bra.b   .L3
.L12:
            cmpi.w  #$80,(A2)
            bne.w   .L3
            move.w  #1,(6,A2)
            bra.w   .L4
.L13:
            move.w  (6,A2),D0
            bne.w   .L3
            move.l  (A3),(8,A2)
            bra.w   .L4
.L14:
            tst.w   ($24,A3)
            beq.b   .L15
            move.b  #1,(A2)
            bra.w   .L4
.L15:
            clr.b   (A2)
            bra.w   .L4
.L16:
            move.b  ($29,A1),(A2)
            bra.w   .L4
.L17:
            btst    #9,(6,A0)
            beq.b   .L18
            rts
.L18:
            move.l  JIODone,-(SP)
            rts
sub_408FD984:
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
.aD9B4:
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
