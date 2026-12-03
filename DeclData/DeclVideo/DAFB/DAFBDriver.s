sDAFBDrvrDir:
            dc.l    sTimDrvrDir-sDAFBDrvrDir        ; sBlock size of the driver
DAFBDrvr:
            dc.w    $5C00                           ; dNeedLock|dStatEnable|dCtlEnable|dNeedGoodBye
            dc.w    0,0,0                           ; delay, event mask, menu
            dc.w    DAFBVidOpen-DAFBDrvr
            dc.w    0                               ; no prime
            dc.w    DAFBVidCtl-DAFBDrvr
            dc.w    DAFBVidStatus-DAFBDrvr
            dc.w    DAFBVidClose-DAFBDrvr
            dc.b    25,'.Display_Video_Apple_DAFB'
            dc.w    0                               ; driver version
.L9:
            dc.b    $01,$03,$0F,$FF,$FF
.L10:
            dc.b    $01,$03,$0F,$FF,$1F
.L11:
            dc.b    $AA,$AA,$AA,$AA,$CC,$CC,$CC,$CC,$F0,$F0,$F0,$F0,$FF,$00,$FF
            ds.b    5
.L12:
            dc.w    $AAAA,$AAAA,$CCCC,$CCCC,$F0F0,$F0F0,$FF00,$FF00
            dc.b    $00,$00,$FF,$FF
DAFBVidOpen:
            moveq   #$2A,D0
            _ResrvMem sys
            moveq   #$2A,D0
            _NewHandle sys,clear
            bne.w   .aC95A
            move.l  A0,($14,A1)
            _HLock
            move.l  (A0),D0
            _StripAddress
            movea.l D0,A3
            movea.l VIA2,A0
            btst    #5,(A0)
            bne.b   .aC7F6
            bset    #$B,($20,A3)
.aC7F6:
            movea.l UnivInfoPtr,A0
            adda.l  (A0),A0
            move.l  ($38,A0),($14,A3)
            move.l  ($68,A0),($18,A3)
            movea.l UnivInfoPtr,A0
            adda.l  (8,A0),A0
            move.l  (4,A0),(A3)
            moveq   #$10,D0
            _NewPtrSysClear
            bne.w   .aC954
            move.l  A0,(8,A3)
            bsr.w   sub_408FCDC6
            bne.w   .aC954
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            move.b  ($29,A1),($32,A0)
            clr.b   ($33,A0)
            _sRsrcInfo
            bne.w   .aC950
            move.l  (4,A0),D1
            move.b  #$40,($32,A0)
            _sFindStruct
            bne.b   .aC87C
            move.b  #$80,($32,A0)
            _sGetBlock
            bne.b   .aC87C
            movea.l (A0),A0
            move.l  A0,($10,A3)
            addq.w  #2,A0
.aC86A:
            tst.b   (A0)+
            bne.b   .aC86A
            move.l  A0,D0
            addq.w  #1,D0
            bclr    #0,D0
            move.l  D0,($C,A3)
            bra.b   .aC8B6
.aC87C:
            moveq   #$C,D0
            addi.w  #$100,D0
            _NewPtrSysClear
            bne.w   .aC950
            move.l  A0,($10,A3)
            move.l  A0,($C,A3)
            move.w  #$1C,(2,A0)
            move.w  #1,(6,A0)
            move.w  #$100,(8,A0)
            move.w  #8,($A,A0)
            lea     ($10C,A0),A0
            move.w  #$FF,D0
.aC8B0:
            move.b  D0,-(A0)
            dbra    D0,.aC8B0
.aC8B6:
            movea.l SP,A0
            move.l  D1,(4,A0)
            move.b  #$7E,($32,A0)
            _sFindStruct
            bne.w   .aC94A
            move.b  ($29,A1),($32,A0)
            _sGetBlock
            bne.b   .aC94A
            move.l  (A0),($1C,A3)
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            subq.w  #8,SP
            move.l  SP,(A0)
            _sReadPRAMrec
            bne.b   .aC948
            moveq   #0,D0
            move.b  (5,SP),D0
            move.b  (6,SP),D1
            lea     ($40,SP),SP
            move.w  D0,($26,A3)
            move.b  ($29,A1),($28,A3)
            btst    #0,D1
            beq.b   .aC910
            bset    #8,($20,A3)
.aC910:
            btst    #1,D1
            sne     ($22,A3)
            btst    #3,D1
            sne     ($23,A3)
            move.w  #$80,($24,A3)
            bsr.w   sub_408FD240
            cmpi.b  #1,D0
            beq.b   .aC938
            cmpi.b  #3,D0
            beq.b   .aC938
            bra.b   .aC944
.aC938:
            bset    #$D,($20,A3)
            bset    #$F,($20,A3)
.aC944:
            moveq   #0,D0
.L13:
            rts
.aC948:
            addq.w  #8,SP
.aC94A:
            movea.l ($10,A3),A0
            _DisposPtr
.aC950:
            lea     ($38,SP),SP
.aC954:
            movea.l ($14,A1),A0
            _DisposHandle
.aC95A:
            moveq   #-$17,D0
            bra.b   .L13
DAFBVidCtl:
            movem.l A0-A1,-(SP)
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            move.w  ($1A,A0),D0
            cmpi.w  #$80,D0
            beq.w   sub_408FCDC6.L4
            cmpi.w  #$81,D0
            beq.w   sub_408FCDC6.L9
            cmpi.w  #$82,D0
            beq.w   sub_408FCDC6.L15
            addq.w  #1,D0
            cmpi.w  #$A,D0
            bhi.b   .L15
            move.w  .L14(PC,D0.w*2),D0
            jmp     .L14(PC,D0.w)
.L14:
            dc.w    .L18-.L14
            dc.w    .L19-.L14
            dc.w    .L16-.L14
            dc.w    .L20-.L14
            dc.w    .L25-.L14
            dc.w    .L49-.L14
            dc.w    .L59-.L14
            dc.w    .L61-.L14
            dc.w    sub_408FCD82.L1-.L14
            dc.w    sub_408FCDC6.L2-.L14
            dc.w    sub_408FCDC6.L3-.L14
.L15:
            moveq   #-$11,D0
            bra.b   .L17
.L16:
            moveq   #0,D0
.L17:
            movem.l (SP)+,A0-A1
            bra.w   DAFBVidStatus.L32
.L18:
            bsr.w   DAFBVidClose
            bra.b   .L16
.L19:
            move.w  #$80,(A2)
            move.w  #$80,($24,A3)
            moveq   #0,D1
            moveq   #0,D0
            move.w  D0,(6,A2)
            bsr.w   sub_408FD318
            bsr.w   sub_408FD240
            move.l  (4,A3),(8,A2)
            bsr.w   sub_408FD49C
            bra.b   .L16
.L20:
            move.w  (A2),D1
            bsr.w   sub_408FD278
            bne.b   .L15
            tst.w   (6,A2)
            bne.b   .L15
            move.w  (A2),D2
            cmp.w   ($24,A3),D2
            beq.w   .L24
            move.w  D2,($24,A3)
            movem.l A4-A6,-(SP)
            movea.l ($C,A3),A0
            lea     ($C,A0),A4
            adda.w  (4,A0),A4
            movea.l A4,A5
            movea.l A4,A6
            cmpi.w  #1,(6,A0)
            beq.b   .L21
            move.w  ($A,A0),D2
            move.w  (8,A0),D0
            addq.w  #7,D2
            lsr.w   #3,D2
            mulu.w  D2,D0
            adda.w  D0,A5
            adda.w  D0,A6
            adda.w  D0,A6
.L21:
            move.w  (8,A0),D3
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,-(SP)
            movea.l ($14,A3),A0
            lea     ($210,A0),A0
            clr.l   (-$10,A0)
            move    SR,-(SP)
            bsr.w   sub_408FD2C8
            move.w  D3,D0
            subq.w  #1,D0
            lsr.w   #1,D3
            moveq   #0,D2
.L22:
            move.b  (0,A4,D3.w),D2
            move.l  D2,(A0)
            move.b  (0,A5,D3.w),D2
            move.l  D2,(A0)
            move.b  (0,A6,D3.w),D2
            move.l  D2,(A0)
            dbra    D0,.L22
            move    (SP)+,SR
            move.b  (SP)+,D0
            _SwapMMUMode
            movem.l (SP)+,A4-A6
            bsr.w   sub_408FD318
            move.w  (A2),($24,A3)
            cmpi.w  #$84,($24,A3)
            bne.b   .L23
            bset    #$A,($20,A3)
            bra.b   .L24
.L23:
            bclr    #$A,($20,A3)
.L24:
            bsr.w   sub_408FD240
            move.l  (4,A3),(8,A2)
            bra.w   .L16
.L25:
            btst    #$A,($20,A3)
            bne.w   .L15
.L26:
            tst.l   (A2)
            beq.w   .L15
            movem.l D4-D7/A1/A4-A6,-(SP)
            move.w  ($20,A3),D5
            cmpi.w  #$FFFF,(4,A2)
            beq.b   .L27
            bset    #$C,D5
.L27:
            movea.l ($C,A3),A0
            move.w  (4,A0),D0
            lea     ($C,A0,D0.w),A4
            movea.l A4,A5
            movea.l A4,A6
            move.w  ($A,A0),D7
            cmpi.w  #1,(6,A0)
            beq.b   .L28
            move.w  (8,A0),D0
            move.w  D7,D1
            addq.w  #7,D1
            lsr.w   #3,D1
            mulu.w  D1,D0
            adda.w  D0,A5
            adda.w  D0,A6
            adda.w  D0,A6
.L28:
            move.w  ($24,A3),D1
            subi.w  #$80,D1
            move.w  ($26,A3),D0
            cmpi.b  #0,D0
            beq.b   .L29
            cmpi.b  #5,D0
            beq.b   .L29
            bra.b   .L30
.L29:
            lea     DAFBDrvr.L10,A0
            bra.b   .L31
.L30:
            lea     DAFBDrvr.L9,A0
.L31:
            moveq   #0,D6
            move.b  (0,A0,D1.w),D6
            move.w  (6,A2),D4
            cmp.w   D6,D4
            bhi.w   .L48
            move.w  (4,A2),D0
            addq.w  #1,D0
            bmi.w   .L48
            move.l  (A2),D0
            _StripAddress
            movea.l D0,A1
            move.w  D4,D1
            addq.w  #1,D4
            moveq   #0,D6
            move.w  ($26,A3),D0
            cmpi.b  #0,D0
            beq.b   .L32
            cmpi.b  #5,D0
            beq.b   .L32
            bra.b   .L34
.L32:
            move.w  ($24,A3),D0
            cmpi.w  #$84,D0
            bne.b   .L34
            bset    #$C,D6
            bclr    #$C,D5
            beq.b   .L35
            move.w  D1,D2
            add.w   (4,A2),D2
.L33:
            move.w  D2,(0,A1,D1.w*8)
            subq.w  #1,D2
            dbra    D1,.L33
            bra.b   .L35
.L34:
            addq.w  #1,D4
            btst    #$C,D5
            beq.b   .L35
            mulu.w  #3,D4
            bra.b   .L36
.L35:
            asl.w   #2,D4
.L36:
            suba.w  D4,SP
            movea.l SP,A0
            move.w  (6,A2),D3
.L37:
            move.w  (A1)+,D1
            btst    #$C,D5
            bne.b   .L39
            btst    #$C,D6
            beq.b   .L38
            bsr.w   sub_408FD268
.L38:
            move.b  D1,(A0)+
.L39:
            move.w  (A1)+,D0
            move.w  (A1)+,D1
            move.w  (A1)+,D2
            tst.w   D5
            bpl.b   .L40
            btst    #$A,D5
            bne.b   .L40
            mulu.w  #$4CCC,D0
            mulu.w  #$970A,D1
            mulu.w  #$1C29,D2
            add.l   D1,D0
            add.l   D2,D0
            bfextu  D0{0:D7},D0
            move.w  D0,D1
            move.w  D0,D2
            bra.b   .L41
.L40:
            bfextu  D0{16:D7},D0
            bfextu  D1{16:D7},D1
            bfextu  D2{16:D7},D2
.L41:
            btst    #$D,D5
            beq.b   .L42
            clr.b   (A0)+
            clr.b   (A0)+
            bra.b   .L43
.L42:
            move.b  (0,A4,D0.w),(A0)+
            move.b  (0,A5,D1.w),(A0)+
.L43:
            move.b  (0,A6,D2.w),(A0)+
            dbra    D3,.L37
            move.w  (6,A2),D3
            movea.l ($14,A3),A4
            lea     ($210,A4),A4
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,-(SP)
            lea     (2,SP),A0
            moveq   #0,D1
            move    SR,-(SP)
            bsr.w   sub_408FD2C8
            btst    #$C,D5
            bne.b   .L45
.L44:
            move.b  (A0)+,D1
            move.l  D1,(-$10,A4)
            move.b  (A0)+,D1
            move.l  D1,(A4)
            move.b  (A0)+,D1
            move.l  D1,(A4)
            move.b  (A0)+,D1
            move.l  D1,(A4)
            dbra    D3,.L44
            bra.b   .L47
.L45:
            move.w  (4,A2),D1
            move.l  D1,(-$10,A4)
.L46:
            move.b  (A0)+,D1
            move.l  D1,(A4)
            move.b  (A0)+,D1
            move.l  D1,(A4)
            move.b  (A0)+,D1
            move.l  D1,(A4)
            dbra    D3,.L46
.L47:
            move    (SP)+,SR
            move.b  (SP)+,D0
            _SwapMMUMode
            adda.w  D4,SP
            movem.l (SP)+,D4-D7/A1/A4-A6
            bra.w   .L16
.L48:
            movem.l (SP)+,D4-D7/A1/A4-A6
            bra.w   .L15
.L49:
            move.l  (A2),D0
            beq.w   .L54
            movea.l D0,A2
            tst.w   (A2)
            bne.w   .L15
            tst.w   (2,A2)
            beq.b   .L50
            cmpi.w  #$1C,(2,A2)
            bne.w   .L15
            tst.w   (4,A2)
            beq.b   .L50
            move.w  ($C,A2),D0
            cmp.w   ($26,A3),D0
            beq.b   .L50
            addq.w  #1,D0
            bne.w   .L15
.L50:
            movea.l ($C,A3),A0
            move.w  (4,A2),D0
            cmp.w   (4,A0),D0
            bne.b   .L51
            move.w  (6,A2),D0
            cmp.w   (6,A0),D0
            beq.b   .L52
            bgt.b   .L51
            movea.l ($10,A3),A0
            _DisposPtr
            clr.l   ($10,A3)
.L51:
            move.w  (8,A2),D0
            mulu.w  (6,A2),D0
            add.w   (4,A2),D0
            addi.w  #$C,D0
            _NewPtrSys
            bne.w   .L15
            move.l  ($10,A3),D0
            move.l  A0,($C,A3)
            tst.l   D0
            beq.b   .L52
            movea.l D0,A0
            _DisposPtr
            movea.l ($C,A3),A0
            move.l  A0,($10,A3)
.L52:
            move.w  (6,A2),D0
            move.w  (4,A2),D1
            move.w  (8,A2),D2
            move.l  (A2)+,(A0)+
            move.l  (A2)+,(A0)+
            move.l  (A2)+,(A0)+
            mulu.w  D0,D2
            add.w   D1,D2
            subq.w  #1,D2
.L53:
            move.b  (A2)+,D0
            move.b  D0,(A0)+
            dbra    D2,.L53
            bra.b   .L57
.L54:
            movea.l ($C,A3),A0
            move.w  (4,A0),D0
            move.w  (6,A0),D2
            subq.w  #1,D2
            move.w  (8,A0),D3
            subq.w  #1,D3
            lea     ($C,A0),A0
            adda.w  D0,A0
.L55:
            move.w  D3,D0
.L56:
            move.b  D0,(A0)
            not.b   (A0)+
            dbra    D0,.L56
            dbra    D2,.L55
.L57:
            btst    #$A,($20,A3)
            beq.b   .L58
            bsr.w   sub_408FD5CC
.L58:
            bra.w   .L16
.L59:
            move.w  ($24,A3),D1
            bsr.w   sub_408FD278
            bne.w   .L15
            move.w  (6,A2),D0
            bne.w   .L15
            bsr.w   sub_408FD49C
            btst    #$A,($20,A3)
            beq.b   .L60
            bsr.w   sub_408FD5CC
.L60:
            bra.w   .L16
.L61:
            btst    #$D,($20,A3)
            beq.b   .L62
            move.b  #1,(A2)
.L62:
            moveq   #0,D1
            bsr.b   sub_408FCD82
            bra.w   .L16
sub_408FCD82:
            move.b  (A2),D0
            bfins   D0,($20,A3){D1:1}
            rts
.L1:
            moveq   #1,D1
            bsr.b   sub_408FCD82
            bne.b   .L2
            bsr.b   sub_408FCDC6
            bne.w   DAFBVidCtl.L15
            bra.w   DAFBVidCtl.L16
.L2:
            bsr.b   DAFBDisableVGuts
            bra.w   DAFBVidCtl.L16
DAFBDisableVGuts:
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,-(SP)
            move    SR,-(SP)
            bsr.w   sub_408FD2C8
            movea.l ($18,A3),A0
            clr.l   ($104,A0)
            move    (SP)+,SR
            move.b  (SP)+,D0
            _SwapMMUMode
            clr.w   D0
            movea.l (8,A3),A0
            _SIntRemove
            rts
sub_408FCDC6:
            movea.l (8,A3),A0
            lea     sub_408FD672,A2
            move.w  #6,(4,A0)
            move.l  A2,(8,A0)
            move.l  A3,($C,A0)
            clr.w   D0
            _SIntInstall
            bne.b   .L1
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,-(SP)
            movea.l ($18,A3),A0
            move.l  ($160,A0),D0
            andi.l  #$FFF,D0
            lsr.l   #1,D0
            addq.w  #1,D0
            move.l  D0,($118,A0)
            move.l  #4,($104,A0)
            move.b  (SP)+,D0
            _SwapMMUMode
            cmp.w   D0,D0
.L1:
            rts
.L2:
            btst    #$A,($20,A3)
            beq.w   DAFBVidCtl.L15
            bra.w   DAFBVidCtl.L26
.L3:
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            clr.b   ($33,A0)
            subq.w  #8,SP
            move.l  SP,(A0)
            _sReadPRAMrec
            move.b  (A2),(3,SP)
            move.b  #$80,(2,SP)
            move.l  SP,(4,A0)
            _sPutPRAMRec
            lea     ($40,SP),SP
            bra.w   DAFBVidCtl.L16
.L4:
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            clr.b   ($33,A0)
            subq.w  #8,SP
            move.l  SP,(A0)
            _sReadPRAMrec
            tst.b   (A2)
            beq.b   .L5
            btst    #8,($20,A3)
            beq.b   .L8
            bclr    #8,($20,A3)
            bclr    #0,(6,SP)
            bra.b   .L6
.L5:
            btst    #8,($20,A3)
            bne.b   .L8
            bset    #8,($20,A3)
            bset    #0,(6,SP)
.L6:
            move.l  SP,(4,A0)
            _sPutPRAMRec
            moveq   #1,D0
            _SwapMMUMode
            move    SR,D1
            bsr.w   sub_408FD2C8
            move    D1,SR
            _SwapMMUMode
            movea.l VIA2,A0
            btst    #8,($20,A3)
            bne.b   .L7
            bclr    #7,($1E00,A0)
            bra.b   .L8
.L7:
            bset    #7,($1E00,A0)
.L8:
            lea     ($40,SP),SP
            bra.w   DAFBVidCtl.L16
.L9:
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            clr.b   ($33,A0)
            subq.w  #8,SP
            move.l  SP,(A0)
            _sReadPRAMrec
            btst    #1,(6,SP)
            beq.b   .L14
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,D1
            btst    #$B,($20,A3)
            bne.b   .L10
            movea.l ($18,A3),A3
            move.l  ($2C,A3),D0
            andi.w  #$FFF,D0
            moveq   #9,D2
            lsr.w   D2,D0
            cmpi.b  #2,D0
            blt.b   .L10
            bra.b   .L13
.L10:
            tst.b   (A2)
            beq.b   .L11
            bclr    #2,(6,SP)
            beq.b   .L13
            bra.b   .L12
.L11:
            bset    #2,(6,SP)
            bne.b   .L13
.L12:
            move.l  SP,(4,A0)
            _sPutPRAMRec
.L13:
            move.b  D1,D0
            _SwapMMUMode
            lea     ($40,SP),SP
            bra.w   DAFBVidCtl.L16
.L14:
            lea     ($40,SP),SP
            bra.w   DAFBVidCtl.L15
.L15:
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            clr.b   ($33,A0)
            subq.w  #8,SP
            move.l  SP,(A0)
            _sReadPRAMrec
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,D1
            movea.l ($18,A3),A1
            tst.b   (A2)
            beq.b   .L16
            clr.l   ($18,A1)
            clr.b   ($23,A3)
            bclr    #3,(6,SP)
            bra.b   .L17
.L16:
            move.l  #1,($18,A1)
            move.b  #1,($23,A3)
            bset    #3,(6,SP)
.L17:
            move.l  SP,(4,A0)
            _sPutPRAMRec
            lea     ($40,SP),SP
            move.b  D1,D0
            _SwapMMUMode
            bra.w   DAFBVidCtl.L16
DAFBVidClose:
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            bsr.w   DAFBDisableVGuts
            moveq   #1,D0
            _SwapMMUMode
            move.l  A0,-(SP)
            movea.l ($18,A3),A0
            clr.l   ($C,A0)
            clr.l   ($10,A0)
            move.l  #1,($100,A0)
            clr.l   ($200,A0)
            move.l  #6,($220,A0)
            move.l  #1,($200,A0)
            clr.l   ($220,A0)
            clr.l   ($200,A0)
            clr.l   ($220,A0)
            movea.l (SP)+,A0
            _SwapMMUMode
            movea.l (8,A3),A0
            _DisposPtr
            movea.l ($10,A3),A0
            _DisposPtr
            movea.l ($1C,A3),A0
            _DisposPtr
            movea.l ($14,A1),A0
            _DisposHandle
            moveq   #0,D0
            rts
DAFBVidStatus:
            movem.l A0-A1,-(SP)
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            move.w  ($1A,A0),D0
            cmpi.w  #$80,D0
            beq.w   .L23
            cmpi.w  #$81,D0
            beq.w   .L25
            cmpi.w  #$82,D0
            beq.w   .L29
            cmpi.w  #9,D0
            bhi.b   .L2
            move.w  .L1(PC,D0.w*2),D0
            jmp     .L1(PC,D0.w)
.L1:
            dc.w    .L2-.L1
            dc.w    .L2-.L1
            dc.w    .L5-.L1
            dc.w    .L6-.L1
            dc.w    .L16-.L1
            dc.w    .L17-.L1
            dc.w    .L18-.L1
            dc.w    .L20-.L1
            dc.w    .L21-.L1
            dc.w    .L22-.L1
.L2:
            moveq   #-$12,D0
            bra.b   .L4
.L3:
            moveq   #0,D0
.L4:
            movem.l (SP)+,A0-A1
            bra.w   .L32
.L5:
            move.w  ($24,A3),(A2)
            clr.w   (6,A2)
            move.l  (4,A3),(8,A2)
            bra.b   .L3
.L6:
            movem.l D4-D6,-(SP)
            tst.l   -(SP)
            move.l  (A2),D0
            beq.w   .L15
            _StripAddress
            move.l  D0,(SP)
            move.w  ($24,A3),D1
            subi.w  #$80,D1
            move.l  D1,D6
            move.w  ($20,A3),D5
            move.w  ($26,A3),D0
            cmpi.b  #0,D0
            beq.b   .L7
            cmpi.b  #5,D0
            beq.b   .L7
            bra.b   .L8
.L7:
            lea     DAFBDrvr.L10,A0
            cmpi.w  #4,D6
            bne.b   .L9
            bset    #$C,D5
            bra.b   .L9
.L8:
            lea     DAFBDrvr.L9,A0
.L9:
            moveq   #0,D3
            move.b  (0,A0,D1.w),D3
            move.w  (6,A2),D4
            bmi.w   .L15
            cmp.w   D3,D4
            bhi.w   .L15
            move.w  D4,D2
            cmpi.w  #$FFFF,(4,A2)
            beq.b   .L11
            move.w  D4,D1
            add.w   (4,A2),D2
            movea.l (SP),A0
.L10:
            move.w  D2,(0,A0,D1.w*8)
            subq.w  #1,D2
            dbra    D1,.L10
.L11:
            moveq   #1,D0
            _SwapMMUMode
            movea.l (SP)+,A0
            movea.l ($14,A3),A2
            adda.w  #$210,A2
            move    SR,-(SP)
            bsr.w   sub_408FD2C8
.L12:
            move.w  (A0),D1
            cmp.w   D3,D1
            bhi.b   .L14
            btst    #$C,D5
            beq.b   .L13
            bsr.w   sub_408FD268
.L13:
            move.l  D1,(-$10,A2)
            nop
            move.l  (A2),D1
            move.b  D1,(2,A0)
            move.b  D1,(3,A0)
            move.l  (A2),D1
            move.b  D1,(4,A0)
            move.b  D1,(5,A0)
            move.l  (A2),D1
            move.b  D1,(6,A0)
            move.b  D1,(7,A0)
.L14:
            addq.w  #8,A0
            dbra    D4,.L12
            move    (SP)+,SR
            _SwapMMUMode
            movem.l (SP)+,D4-D6
            bra.w   .L3
.L15:
            tst.l   (SP)+
            movem.l (SP)+,D4-D6
            bra.w   .L2
.L16:
            move.w  (A2),D1
            move.w  D1,D2
            bsr.w   sub_408FD278
            bne.w   .L2
            move.w  #1,(6,A2)
            bra.w   .L3
.L17:
            tst.w   (6,A2)
            bne.w   .L2
            move.l  (4,A3),(8,A2)
            bra.w   .L3
.L18:
            moveq   #0,D1
.L19:
            bfextu  ($20,A3){D1:1},D0
            move.b  D0,(A2)
            bra.w   .L3
.L20:
            moveq   #1,D1
            bra.b   .L19
.L21:
            move.l  ($C,A3),(A2)
            bra.w   .L3
.L22:
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            clr.b   ($33,A0)
            subq.w  #8,SP
            move.l  SP,(A0)
            _sReadPRAMrec
            move.b  (3,SP),(A2)
            lea     ($40,SP),SP
            bra.w   .L3
.L23:
            btst    #8,($20,A3)
            bne.b   .L24
            move.b  #1,(A2)
            bra.w   .L3
.L24:
            clr.b   (A2)
            bra.w   .L3
.L25:
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            clr.b   ($33,A0)
            subq.w  #8,SP
            move.l  SP,(A0)
            _sReadPRAMrec
            btst    #1,(6,SP)
            beq.b   .L28
            btst    #2,(6,SP)
            bne.b   .L26
            move.b  #1,(A2)
            bra.b   .L27
.L26:
            clr.b   (A2)
.L27:
            lea     ($40,SP),SP
            bra.w   .L3
.L28:
            lea     ($40,SP),SP
            bra.w   .L2
.L29:
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,-(SP)
            movea.l ($18,A3),A0
            move.l  ($18,A0),D0
            btst    #0,D0
            bne.b   .L30
            move.b  #1,(A2)
            bra.b   .L31
.L30:
            clr.b   (A2)
.L31:
            move.b  (SP)+,D0
            _SwapMMUMode
            bra.w   DAFBVidCtl.L16
.L32:
            btst    #9,(6,A0)
            beq.b   .L33
            rts
.L33:
            move.l  JIODone,-(SP)
            rts
sub_408FD240:
            movem.l D1/A0-A1,-(SP)
            move.w  ($24,A3),D1
            subi.w  #$80,D1
            movea.l ($1C,A3),A1
            mulu.w  #$48,D1
            lea     ($4C,A1,D1.w),A1
            movea.l (A3),A0
            adda.l  ($C,A1),A0
            move.l  A0,(4,A3)
            movem.l (SP)+,D1/A0-A1
            rts
sub_408FD268:
            move.l  D0,-(SP)
            moveq   #0,D0
            move.w  D1,D0
            lsl.w   #3,D1
            lsr.w   #2,D0
            or.w    D0,D1
            move.l  (SP)+,D0
            rts
sub_408FD278:
            movem.l D0/A0,-(SP)
            subi.w  #$80,D1
            blt.b   .L4
            movea.l ($1C,A3),A0
            lea     ($10,A0),A0
            move.b  ($28,A3),D0
            cmpi.b  #$D9,D0
            beq.b   .L2
            cmpi.b  #$DB,D0
            beq.b   .L2
            cmpi.b  #$DD,D0
            beq.b   .L2
            cmpi.b  #$DF,D0
            beq.b   .L2
            btst    #0,D0
            beq.b   .L1
            bra.b   .L2
.L1:
            moveq   #0,D0
            bra.b   .L3
.L2:
            moveq   #1,D0
.L3:
            move.b  (0,A0,D0.w),D0
            subi.w  #$80,D0
            cmp.w   D0,D1
            bgt.b   .L4
            cmp.w   D1,D1
.L4:
            movem.l (SP)+,D0/A0
            rts
sub_408FD2C8:
            move.l  A0,-(SP)
            move.l  D0,-(SP)
            move    SR,-(SP)
            moveq   #7,D0
            and.b   (SP),D0
            subq.b  #2,D0
            bge.b   .L1
            ori     #$200,SR
            andi    #$FAFF,SR
.L1:
            tst.w   (SP)+
            movea.l ($18,A3),A0
            clr.l   ($10C,A0)
            movem.l D0/A0,-(SP)
            movea.l A0,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L2:
            tst.l   (A0)
            dbra    D0,.L2
            movem.l (SP)+,D0/A0
            move.l  ($100,A0),D0
            btst    #0,D0
            bne.b   .L4
.L3:
            move.l  ($108,A0),D0
            btst    #2,D0
            beq.b   .L3
.L4:
            move.l  (SP)+,D0
            movea.l (SP)+,A0
            rts
sub_408FD318:
            movem.l D0-D2/A0-A2/A4,-(SP)
            movea.l ($18,A3),A4
            movea.l ($1C,A3),A1
            move.w  D1,D2
            mulu.w  #$48,D2
            lea     ($14,A1,D2.w),A1
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,-(SP)
            movea.l A4,A2
            move.w  #4,D2
.L1:
            move.w  (A1)+,D0
            move.l  D0,(A2)+
            dbra    D2,.L1
            movem.l D0/A0,-(SP)
            movea.l A4,A0
            move.l  ($10,A0),D0
            bfextu  D0{31:1},D0
            bne.b   .L2
            tst.b   ($23,A3)
            beq.b   .L4
            moveq   #1,D0
            bra.b   .L3
.L2:
            moveq   #0,D0
.L3:
            move.l  D0,($18,A0)
.L4:
            btst    #$B,($20,A3)
            bne.b   .L5
            ori.l   #$800,($10,A0)
.L5:
            movem.l (SP)+,D0/A0
            movea.l A4,A2
            lea     ($100,A2),A2
            move.w  (A1)+,D0
            move.l  D0,(A2)
            lea     ($24,A2),A2
            move.w  #$11,D2
.L6:
            move.w  (A1)+,D0
            move.l  D0,(A2)+
            dbra    D2,.L6
            movea.l A4,A2
            clr.l   ($200,A4)
            lea     ($220,A2),A2
            move.w  (A1)+,D0
            move.l  D0,(A2)
            nop
            tst.l   ($200,A4)
            movem.l D0/A0,-(SP)
            move.w  ($26,A3),D0
            cmpi.b  #0,D0
            beq.b   .L7
            cmpi.b  #5,D0
            beq.b   .L7
            bra.b   .L8
.L7:
            move.w  D1,D0
            cmpi.w  #4,D0
            bne.b   .L8
            movea.l ($18,A3),A0
            move.l  #1,($200,A0)
            move.l  #$C0,($220,A0)
            nop
            tst.l   ($200,A0)
.L8:
            movem.l (SP)+,D0/A0
            tst.b   ($22,A3)
            beq.b   .L9
            move.w  (A1)+,D0
            move.l  D0,($168,A4)
            move.w  (A1)+,D0
            move.l  D0,($140,A4)
            move.w  (A1)+,D0
            move.l  D0,($144,A4)
.L9:
            move    SR,-(SP)
            bsr.w   sub_408FD2C8
            move    (SP)+,SR
            move.l  A0,-(SP)
            movea.l A4,A0
            adda.w  #$20,A0
            move.l  #3,(A0)
            movem.l D0/A0,-(SP)
            movea.l A4,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L10:
            tst.l   (A0)
            dbra    D0,.L10
            movem.l (SP)+,D0/A0
            move.l  #7,(A0)
            movem.l D0/A0,-(SP)
            movea.l A4,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L11:
            tst.l   (A0)
            dbra    D0,.L11
            movem.l (SP)+,D0/A0
            move.l  #3,(A0)
            movem.l D0/A0,-(SP)
            movea.l A4,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L12:
            tst.l   (A0)
            dbra    D0,.L12
            movem.l (SP)+,D0/A0
            move.l  #2,(A0)
            movem.l D0/A0,-(SP)
            movea.l A4,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L13:
            tst.l   (A0)
            dbra    D0,.L13
            movem.l (SP)+,D0/A0
            clr.l   (A0)
            movem.l D0/A0,-(SP)
            movea.l A4,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L14:
            tst.l   (A0)
            dbra    D0,.L14
            movem.l (SP)+,D0/A0
            movea.l (SP)+,A0
            move.b  (SP)+,D0
            _SwapMMUMode
            movem.l (SP)+,D0-D2/A0-A2/A4
            rts
sub_408FD49C:
            movem.l D0-D6/A0-A2,-(SP)
            move.w  ($26,A3),D0
            cmpi.b  #0,D0
            beq.b   .L1
            cmpi.b  #5,D0
            beq.b   .L1
            bra.b   .L2
.L1:
            lea     DAFBDrvr.L12,A0
            move.l  (0,A0,D1.w*4),D4
            cmpi.w  #4,D1
            bne.b   .L3
            move.l  D4,D5
            moveq   #0,D6
            movea.l (4,A3),A2
            bra.b   .L4
.L2:
            lea     DAFBDrvr.L11,A0
            move.l  (0,A0,D1.w*4),D4
.L3:
            move.l  D4,D5
            moveq   #-1,D6
            movea.l (A3),A2
            cmpi.w  #4,D1
            bne.b   .L4
            not.l   D5
            moveq   #0,D6
.L4:
            movea.l ($1C,A3),A1
            mulu.w  #$48,D1
            lea     ($4C,A1,D1.w),A1
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,D2
            move.b  ($28,A3),D3
            cmpi.b  #$C2,D3
            beq.b   .L5
            cmpi.b  #$C3,D3
            beq.b   .L5
            cmpi.b  #$D9,D3
            beq.b   .L6
            cmpi.b  #$DB,D3
            beq.b   .L6
            cmpi.b  #$DD,D3
            beq.b   .L6
            cmpi.b  #$DF,D3
            bra.b   .L9
.L5:
            move.w  #$200,D0
            bra.b   .L7
.L6:
            move.w  #$400,D0
.L7:
            suba.w  D0,A2
            lsr.w   #2,D0
            subq.w  #1,D0
.L8:
            move.l  D6,(A2)+
            dbra    D0,.L8
.L9:
            move.w  (4,A1),D1
            bra.b   .L12
.L10:
            move.w  (6,A1),D0
.L11:
            move.l  D6,(A2)+
            dbra    D0,.L11
            adda.w  ($A,A1),A2
.L12:
            dbra    D1,.L10
            move.w  (A1),D1
.L13:
            move.w  (8,A1),D0
            bra.b   .L15
.L14:
            move.l  D6,(A2)+
.L15:
            dbra    D0,.L14
            move.w  (2,A1),D0
.L16:
            move.l  D4,(A2)+
            btst    #$A,($20,A3)
            bne.b   .L17
            cmpi.b  #$EA,D3
            beq.b   .L18
            cmpi.b  #$EB,D3
            beq.b   .L18
.L17:
            move.l  D5,(A2)+
.L18:
            dbra    D0,.L16
            not.l   D4
            not.l   D5
            move.w  (8,A1),D0
            bra.b   .L20
.L19:
            move.l  D6,(A2)+
.L20:
            dbra    D0,.L19
            adda.w  ($A,A1),A2
            dbra    D1,.L13
            move.w  (4,A1),D1
            cmpi.b  #$D9,D3
            beq.b   .L21
            cmpi.b  #$DB,D3
            beq.b   .L21
            cmpi.b  #$DD,D3
            beq.b   .L21
            cmpi.b  #$DF,D3
            bra.b   .L22
.L21:
            addq.w  #1,D1
.L22:
            bra.b   .L25
.L23:
            move.w  (6,A1),D0
.L24:
            move.l  D6,(A2)+
            dbra    D0,.L24
            adda.w  ($A,A1),A2
.L25:
            dbra    D1,.L23
            move.b  D2,D0
            _SwapMMUMode
            movem.l (SP)+,D0-D6/A0-A2
            rts
sub_408FD5CC:
            movem.l D0-D3/D5/A0/A4-A6,-(SP)
            movea.l ($C,A3),A0
            move.w  (4,A0),D0
            lea     ($C,A0),A4
            adda.w  D0,A4
            movea.l A4,A5
            movea.l A4,A6
            cmpi.w  #1,(6,A0)
            beq.b   .L1
            move.w  ($A,A0),D1
            addq.w  #7,D1
            lsr.w   #3,D1
            mulu.w  (8,A0),D1
            adda.w  D1,A5
            adda.w  D1,A6
            adda.w  D1,A6
.L1:
            move.w  (8,A0),D2
            subq.w  #1,D2
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,-(SP)
            movea.l ($14,A3),A0
            lea     ($210,A0),A0
            clr.l   (-$10,A0)
            move.w  ($20,A3),D5
            move.w  ($26,A3),D0
            cmpi.b  #0,D0
            beq.b   .L2
            cmpi.b  #5,D0
            beq.b   .L2
            bra.b   .L3
.L2:
            bset    #$C,D5
            move.w  #$1F,D2
.L3:
            move    SR,-(SP)
            bsr.w   sub_408FD2C8
            moveq   #0,D0
            moveq   #0,D3
            moveq   #0,D1
.L4:
            move.w  D3,D1
            btst    #$C,D5
            beq.b   .L5
            bsr.w   sub_408FD268
            move.l  D1,(-$10,A0)
.L5:
            move.b  (0,A4,D1.w),D0
            move.l  D0,(A0)
            move.b  (0,A5,D1.w),D0
            move.l  D0,(A0)
            move.b  (0,A6,D1.w),D0
            move.l  D0,(A0)
            addq.w  #1,D3
            dbra    D2,.L4
            move    (SP)+,SR
            move.b  (SP)+,D0
            _SwapMMUMode
            movem.l (SP)+,D0-D3/D5/A0/A4-A6
            rts
sub_408FD672:
            movem.l D1/A0,-(SP)
            moveq   #1,D0
            jsr     ([JSwapMMU.w])
            movem.l (SP)+,D1/A0
            move.b  D0,-(SP)
            movea.l ($18,A1),A0
            clr.l   ($10C,A0)
            move.b  (SP)+,D0
            movem.l D1/A0,-(SP)
            jsr     ([JSwapMMU.w])
            movem.l (SP)+,D1/A0
            clr.w   D0
            movea.l ($D28).w,A0
            jsr     (A0)
            moveq   #1,D0
            rts
