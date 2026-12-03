sRBVDrvrDir:
            dc.l    sV8DrvrDir-sRBVDrvrDir          ; sBlock size of the driver
VidDrvr:
            dc.w    $4C00                           ; dNeedLock|dStatEnable|dCtlEnable
            dc.w    0,0,0                           ; delay, event mask, menu
            dc.w    VideoOpen-VidDrvr
            dc.w    VidDrvr-VidDrvr                 ; no prime
            dc.w    VideoCtl-VidDrvr
            dc.w    VideoStatus-VidDrvr
            dc.w    VideoClose-VidDrvr
            dc.b    25,'.Display_Video_Apple_RBV1'
            dc.w    1                               ; driver version
CountTbl:
            dc.w    $0103,$0FFF
StartTbl:
            dc.b    $FE,$FC,$F0,$00
VideoOpen:
            moveq   #$28,D0
            _ResrvMem sys
            moveq   #$28,D0
            _NewHandle sys,clear
            bne.w   OpError1
            move.l  A0,($14,A1)
            _HLock
            movea.l (A0),A3
            movea.l UnivInfoPtr,A0
            adda.l  (A0),A0
            move.l  ($38,A0),($C,A3)
            lea     TimeHandler,A0
            move.l  A0,($16,A3)
            lea     ($10,A3),A0
            _InsTime
            moveq   #$10,D0
            _NewPtrSysClear
            bne.w   OpError
            move.l  A0,(4,A3)
            bsr.w   EnableVGuts_RBVDriver
            bne.w   OpError
            movea.l VIA2,A0
            move.b  ($10,A0),D0
            lsr.b   #3,D0
            andi.w  #7,D0
            move.w  D0,($22,A3)
            cmpi.w  #1,D0
            bne.b   .Box
            ori.b   #$A0,($1E,A3)
.Box:
            cmpi.b  #$A,BoxFlag
            bne.b   .Gamma
            bset    #$B,($1E,A3)
.Gamma:
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            move.b  ($29,A1),($32,A0)
            clr.b   ($33,A0)
            clr.b   ($34,A0)
            _sRsrcInfo
            move.b  #$40,($32,A0)
            _sFindStruct
            bne.b   OpError
            move.b  #$80,($32,A0)
            _sGetBlock
            bne.b   OpError
            movea.l (A0),A0
            move.l  A0,($24,A3)
            addq.w  #2,A0
.Name:
            tst.b   (A0)+
            bne.b   .Name
            move.l  A0,D0
            addq.w  #1,D0
            bclr    #0,D0
            move.l  D0,(8,A3)
            lea     ($38,SP),SP
            moveq   #0,D0
EndOpen:
            rts
OpError:
            lea     ($10,A3),A0
            _RmvTime
            movea.l ($14,A1),A0
            _DisposHandle
OpError1:
            moveq   #-$17,D0
            lea     ($38,SP),SP
            bra.b   EndOpen
VideoCtl:
            move.l  A0,-(SP)
            move.w  ($1A,A0),D0
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            movea.l (A3),A3
            cmpi.w  #9,D0
            bhi.b   CtlBad
            move.w  CtlJumpTbl(PC,D0.w*2),D0
            jmp     CtlJumpTbl(PC,D0.w)
CtlJumpTbl:
            dc.w    VidReset-CtlJumpTbl
            dc.w    CtlGood-CtlJumpTbl
            dc.w    SetVidMode-CtlJumpTbl
            dc.w    SetEntries-CtlJumpTbl
            dc.w    SetGamma-CtlJumpTbl
            dc.w    GrayPage-CtlJumpTbl
            dc.w    SetGray-CtlJumpTbl
            dc.w    SetInterrupt-CtlJumpTbl
            dc.w    CtlBad-CtlJumpTbl
            dc.w    SetDefaultMode-CtlJumpTbl
CtlBad:
            moveq   #-$11,D0
            bra.b   CtlDone
CtlGood:
            moveq   #0,D0
CtlDone:
            movea.l (SP)+,A0
            bra.w   ExitDrvr
VidReset:
            move.w  #$80,(A2)
            move.w  #$80,($20,A3)
            move.w  #1,D1
            moveq   #0,D0
            move.w  D0,(6,A2)
            bsr.w   RBVSetDepth
            move.l  (A3),(8,A2)
            bsr.w   GrayScreen
            bra.b   CtlGood
SetVidMode:
            move.w  (A2),D1
            bsr.w   ChkMode
            bne.b   CtlBad
            cmpi.w  #0,(6,A2)
            bne.b   CtlBad
            move.w  (A2),D2
            cmp.w   ($20,A3),D2
            beq.b   ModeOK1
            move.w  D2,($20,A3)
            movea.l (8,A3),A0
            move.w  (4,A0),D3
            move.w  (8,A0),D2
            lsr.w   #1,D2
            lea     ($C,A0),A0
            adda.w  D3,A0
            move.b  (0,A0,D2.w),D3
            move    SR,-(SP)
            moveq   #7,D0
            and.b   (SP),D0
            subq.b  #2,D0
            bge.b   .OK
            ori     #$200,SR
            andi    #$FAFF,SR
.OK:
            bsr.w   WaitVSync
            movea.l ($C,A3),A0
            addq.w  #4,A0
            clr.b   (-4,A0)
            move.w  #$FF,D2
.Repeat:
            move.b  D3,(A0)
            move.b  D3,(A0)
            move.b  D3,(A0)
            dbra    D2,.Repeat
            move    (SP)+,SR
            bsr.w   RBVSetDepth
ModeOK1:
            move.l  (A3),(8,A2)
            bra.w   CtlGood
SetEntries:
            move.l  (A2),D0
            beq.w   CtlBad
            movem.l D4-D7/A1/A4-A6,-(SP)
            move.w  ($1E,A3),D5
            cmpi.w  #$FFFF,(4,A2)
            beq.b   .L32
            bset    #$C,D5
.L32:
            movea.l (8,A3),A0
            move.w  (4,A0),D0
            lea     ($C,A0),A4
            adda.w  D0,A4
            movea.l A4,A5
            movea.l A4,A6
            move.w  ($A,A0),D7
            cmpi.w  #1,(6,A0)
            beq.b   OneTbl
            move.w  (8,A0),D0
            move.w  D7,D1
            addq.w  #7,D1
            lsr.w   #3,D1
            mulu.w  D1,D0
            adda.w  D0,A5
            adda.w  D0,A6
            adda.w  D0,A6
OneTbl:
            move.w  ($20,A3),D1
            subi.w  #$80,D1
            lea     CountTbl,A1
            move.b  (0,A1,D1.w),D6
            lea     StartTbl,A1
            move.b  (0,A1,D1.w),D5
            move.w  (6,A2),D3
            cmp.b   D6,D3
            bhi.w   BadExit
            move.l  D3,D4
            addq.w  #1,D4
            btst    #$C,D5
            beq.b   .isIndex
            mulu.w  #3,D4
            bra.b   .allocIt
.isIndex:
            asl.w   #2,D4
.allocIt:
            suba.w  D4,SP
            movea.l SP,A0
            movea.l (A2),A1
SetupLoop:
            move.w  (A1)+,D0
            btst    #$C,D5
            bne.b   .SLSeq
            add.b   D5,D0
            move.b  D0,(A0)+
.SLSeq:
            move.w  (A1)+,D0
            move.w  (A1)+,D1
            move.w  (A1)+,D2
            tst.w   D5
            bpl.b   NoGray
            mulu.w  #$4CCC,D0
            mulu.w  #$970A,D1
            mulu.w  #$1C29,D2
            add.l   D1,D0
            add.l   D2,D0
            bfextu  D0{0:D7},D1
            move.w  D1,D0
            move.w  D1,D2
            bra.b   WriteSP
NoGray:
            bfextu  D0{16:D7},D0
            bfextu  D1{16:D7},D1
            bfextu  D2{16:D7},D2
WriteSP:
            btst    #$D,D5
            beq.b   Brighter
            clr.w   (A0)+
            bra.b   Looper
Brighter:
            move.b  (0,A4,D0.w),(A0)+
            move.b  (0,A5,D1.w),(A0)+
Looper:
            move.b  (0,A6,D2.w),(A0)+
            dbra    D3,SetupLoop
            move.w  (6,A2),D3
            movea.l ($C,A3),A3
            move.b  #$FF,(8,A3)
            lea     (4,A3),A3
            move    SR,-(SP)
            moveq   #7,D0
            and.b   (SP),D0
            subq.b  #2,D0
            bge.b   .L42
            ori     #$200,SR
            andi    #$FAFF,SR
.L42:
            bsr.w   WaitVSync
            lea     (2,SP),A0
            btst    #$C,D5
            bne.b   SeqWrite
IndexWrite:
            move.b  (A0)+,(-4,A3)
            move.b  (A0)+,(A3)
            move.b  (A0)+,(A3)
            move.b  (A0)+,(A3)
            dbra    D3,IndexWrite
            bra.b   SEDone
SeqWrite:
            move.w  (4,A2),D0
            add.b   D5,D0
            move.b  D0,(-4,A3)
SeqLoop:
            move.b  (A0)+,(A3)
            move.b  (A0)+,(A3)
            move.b  (A0)+,(A3)
            dbra    D3,SeqLoop
SEDone:
            move    (SP)+,SR
            adda.w  D4,SP
            movem.l (SP)+,D4-D7/A1/A4-A6
            bra.w   CtlGood
BadExit:
            movem.l (SP)+,D4-D7/A1/A4-A6
            bra.w   CtlBad
SetGamma:
            move.l  (A2),D0
            beq.w   ChangeTable.L53
            movea.l D0,A2
            tst.w   (A2)
            bne.w   CtlBad
            tst.w   (2,A2)
            beq.b   ChangeTable
            cmpi.w  #$18,(2,A2)
            bne.w   CtlBad
            tst.w   (4,A2)
            beq.b   ChangeTable
            move.w  ($C,A2),D0
            cmp.w   ($22,A3),D0
            beq.b   ChangeTable
            addq.w  #1,D0
            bne.w   CtlBad
ChangeTable:
            movea.l (8,A3),A0
            move.w  (4,A2),D0
            cmp.w   (4,A0),D0
            bne.b   .L50
            move.w  (6,A2),D0
            cmp.w   (6,A0),D0
            beq.b   .L51
            bgt.b   .L50
            _DisposPtr
            clr.l   (8,A3)
.L50:
            move.w  (8,A2),D0
            mulu.w  (6,A2),D0
            add.w   (4,A2),D0
            addi.w  #$C,D0
            _NewPtrSys
            bne.w   CtlBad
            move.l  (8,A3),D0
            move.l  A0,(8,A3)
            tst.l   D0
            beq.b   .L51
            movea.l D0,A0
            _DisposPtr
            movea.l (8,A3),A0
.L51:
            move.w  (6,A2),D0
            move.w  (4,A2),D1
            move.w  (8,A2),D2
            move.l  (A2)+,(A0)+
            move.l  (A2)+,(A0)+
            move.l  (A2)+,(A0)+
            mulu.w  D0,D2
            add.w   D1,D2
            subq.w  #1,D2
.L52:
            move.b  (A2)+,D0
            move.b  D0,(A0)+
            dbra    D2,.L52
            bra.w   CtlGood
.L53:
            movea.l (8,A3),A0
            move.w  (4,A0),D0
            move.w  (6,A0),D2
            subq.w  #1,D2
            lea     ($C,A0),A0
            adda.w  D0,A0
.L54:
            move.w  #$FF,D0
.L55:
            move.b  D0,(A0)
            not.b   (A0)+
            dbra    D0,.L55
            dbra    D2,.L54
            bra.w   CtlGood
GrayPage:
            move.w  ($20,A3),D1
            move.w  D1,(A2)
            bsr.w   ChkMode
            bne.w   CtlBad
            move.w  (6,A2),D0
            bne.w   CtlBad
            bsr.w   GrayScreen
            bra.w   CtlGood
SetGray:
            btst    #$D,($1E,A3)
            beq.b   .L58
            move.b  #1,(A2)
.L58:
            moveq   #0,D1
            bsr.b   SetIntCom
            bra.w   CtlGood
SetIntCom:
            move.b  (A2),D0
            bfins   D0,($1E,A3){D1:1}
            rts
SetInterrupt:
            moveq   #1,D1
            bsr.b   SetIntCom
            bne.b   DisableThem
            bsr.b   EnableVGuts_RBVDriver
            bne.w   CtlBad
            bra.w   CtlGood
DisableThem:
            bsr.b   DisableVGuts
            bra.w   CtlGood
DisableVGuts:
            bsr.w   WaitVSync
            movea.l VIA2,A0
            move.b  #$40,($12,A0)
            clr.w   D0
            movea.l (4,A3),A0
            _SIntRemove
            rts
EnableVGuts_RBVDriver:
            movea.l (4,A3),A0
            lea     GrayScreen.L12,A2
            move.w  #6,(4,A0)
            move.l  A2,(8,A0)
            movea.l ($14,A1),A2
            movea.l (A2),A2
            move.l  A2,($C,A0)
            clr.w   D0
            _SIntInstall
            bne.b   .L1
            move.l  A0,-(SP)
            movea.l VIA2,A0
            move.b  #$C0,($12,A0)
            movea.l (SP)+,A0
            move.w  D0,D0
            rts
.L1:
            moveq   #1,D0
            rts
SetDefaultMode:
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            clr.b   ($33,A0)
            subq.w  #8,SP
            move.l  SP,(A0)
            _sReadPRAMrec
            move.b  (A2),(3,SP)
            move.l  SP,(4,A0)
            _sPutPRAMRec
            lea     ($40,SP),SP
            bra.w   CtlGood
VideoClose:
            movea.l ($14,A1),A3
            movea.l (A3),A3
            bsr.w   DisableVGuts
            lea     ($10,A3),A0
            _RmvTime
            movea.l (4,A3),A0
            _DisposPtr
            movea.l ($24,A3),A0
            _DisposPtr
            movea.l ($14,A1),A0
            _DisposHandle
            moveq   #0,D0
            rts
VideoStatus:
            move.l  A0,-(SP)
            move.w  ($1A,A0),D0
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            movea.l (A3),A3
            cmpi.w  #9,D0
            bhi.b   .L2
            lsl.w   #1,D0
            move.w  .L1(PC,D0.w),D0
            jmp     .L1(PC,D0.w)
.L1:
            dc.w    .L2-.L1
            dc.w    .L2-.L1
            dc.w    .L5-.L1
            dc.w    .L6-.L1
            dc.w    .L11-.L1
            dc.w    .L12-.L1
            dc.w    .L13-.L1
            dc.w    .L15-.L1
            dc.w    .L16-.L1
            dc.w    .L17-.L1
.L2:
            moveq   #-$12,D0
            bra.b   .L4
.L3:
            moveq   #0,D0
.L4:
            movea.l (SP)+,A0
            bra.w   ExitDrvr
.L5:
            move.w  ($20,A3),(A2)
            clr.w   (6,A2)
            move.l  (A3),(8,A2)
            bra.b   .L3
.L6:
            move.l  (A2),D0
            beq.b   .L2
            movem.l D1/D4/A1/A3-A4,-(SP)
            movea.l D0,A4
            move.w  ($20,A3),D1
            subi.w  #$80,D1
            lea     CountTbl,A0
            move.b  (0,A0,D1.w),D3
            lea     StartTbl,A0
            move.b  (0,A0,D1.w),D4
            move.w  (6,A2),D0
            move.w  D0,D2
            cmpi.w  #$FFFF,(4,A2)
            beq.b   .L8
            move.w  D0,D1
            add.w   (4,A2),D2
.L7:
            move.w  D2,(0,A4,D1.w*8)
            subq.w  #1,D2
            dbra    D1,.L7
.L8:
            movea.l ($C,A3),A1
            addq.w  #4,A1
            move    SR,-(SP)
            moveq   #7,D1
            and.b   (SP),D1
            subq.b  #2,D1
            bge.b   .L9
            ori     #$200,SR
            andi    #$FAFF,SR
.L9:
            move.w  (A4),D1
            cmp.b   D3,D1
            bhi.b   .L10
            add.b   D4,D1
            move.b  D1,(8,A1)
            move.b  (A1),D1
            move.b  D1,(2,A4)
            move.b  D1,(3,A4)
            move.b  (A1),D1
            move.b  D1,(4,A4)
            move.b  D1,(5,A4)
            move.b  (A1),D1
            move.b  D1,(6,A4)
            move.b  D1,(7,A4)
.L10:
            addq.l  #8,A4
            dbra    D0,.L9
            move    (SP)+,SR
            movem.l (SP)+,D1/D4/A1/A3-A4
            bra.w   .L3
.L11:
            move.w  (A2),D1
            move.w  D1,D2
            bsr.w   ChkMode
            bgt.w   .L2
            move.w  #1,(6,A2)
            bra.w   .L3
.L12:
            move.w  ($20,A3),D1
            move.w  D1,(A2)
            bsr.w   ChkMode
            move.w  (6,A2),D0
            cmpi.w  #0,D0
            bne.w   .L2
            move.l  (A3),(8,A2)
            bra.w   .L3
.L13:
            moveq   #0,D1
.L14:
            bfextu  ($1E,A3){D1:1},D0
            move.b  D0,(A2)
            bra.w   .L3
.L15:
            moveq   #1,D1
            bra.b   .L14
.L16:
            move.l  (8,A3),(A2)
            bra.w   .L3
.L17:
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
ExitDrvr:
            btst    #9,(6,A0)
            beq.b   .L19
            rts
.L19:
            movea.l JIODone,A0
            jmp     (A0)
ChkMode:
            movem.l D0/D2,-(SP)
            subi.b  #$80,D1
            move.w  #3,D2
            move.w  ($22,A3),D0
            cmpi.w  #7,D0
            beq.b   .L2
            cmpi.w  #2,D0
            beq.b   .L2
            cmpi.w  #6,D0
            beq.b   .L1
            subq.w  #1,D2
.L1:
            btst    #$B,($1E,A3)
            beq.b   .L2
            subq.w  #1,D2
.L2:
            cmp.w   D2,D1
            bgt.b   .L3
            cmp.w   D1,D1
.L3:
            movem.l (SP)+,D0/D2
            rts
WaitVSync:
            movem.l D0/A0,-(SP)
            move    SR,-(SP)
            moveq   #7,D0
            and.b   (SP),D0
            subq.b  #2,D0
            bge.b   .L1
            ori     #$200,SR
            andi    #$FAFF,SR
.L1:
            movea.l VIA2,A0
            addq.w  #2,A0
.L2:
            move.b  (A0),D0
            btst    #6,D0
            beq.b   .L2
.L3:
            move.b  (A0),D0
            btst    #6,D0
            bne.b   .L3
            move    (SP)+,SR
            movem.l (SP)+,D0/A0
            rts
RBVSetDepth:
            movem.l D0/A0-A1,-(SP)
            movea.l VIA2,A0
            lea     ($10,A0),A0
            move.b  D1,(A0)
            move.w  (A2),($20,A3)
            movea.l UnivInfoPtr,A1
            adda.l  (8,A1),A1
            move.l  (4,A1),(A3)
            addi.l  #0,(A3)
            movem.l (SP)+,D0/A0-A1
            rts
GrayScreen:
            movem.l D0-D3/A0-A1,-(SP)
            move.w  ($22,A3),D0
            lea     .L7,A1
            move.l  (0,A1,D1.w*4),D3
            cmpi.w  #2,D0
            bne.b   .L1
            lea     .L9,A1
            bra.b   .L4
.L1:
            cmpi.w  #6,D0
            bne.b   .L2
            lea     .L10,A1
            bra.b   .L4
.L2:
            cmpi.w  #7,D0
            bne.b   .L3
            lea     .L11,A1
            bra.b   .L4
.L3:
            lea     .L8,A1
.L4:
            movea.l (A3),A0
            move.w  (A1),D0
.L5:
            move.w  (2,A1,D1.w*2),D2
.L6:
            move.l  D3,(A0)+
            dbra    D2,.L6
            not.l   D3
            dbra    D0,.L5
            movem.l (SP)+,D0-D3/A0-A1
            rts
.L7:
            dc.w    $AAAA,$AAAA,$CCCC,$CCCC,$F0F0,$F0F0,$FF00,$FF00
.L8:
            dc.w    $0365,$0013,$0027,$004F
.L9:
            dc.w    $017F,$000F,$001F,$003F,$007F
.L10:
            dc.w    $01DF,$0013,$0027,$004F,$009F
.L11:
            dc.w    $0155,$000F,$001F,$003F,$007F
.L12:
            move.l  A1,-(SP)
            clr.w   D0
            movea.l ($D28).w,A0
            jsr     (A0)
            movea.l (SP)+,A1
            movea.l VIA2,A0
            btst    #6,(2,A0)
            bne.b   .L13
            move.b  #$40,($12,A0)
            lea     ($10,A1),A0
            moveq   #2,D0
            movea.l ($568).w,A1
            jsr     (A1)
.L13:
            moveq   #1,D0
            rts
TimeHandler:
            movea.l VIA2,A0
            move.b  #$C0,($12,A0)
            rts
