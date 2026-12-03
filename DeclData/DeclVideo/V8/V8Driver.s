sV8DrvrDir:
            dc.l    sDAFBDrvrDir-sV8DrvrDir                ; sBlock size of the driver
V8Drvr:
            dc.w    $4C00                           ; dNeedLock|dStatEnable|dCtlEnable
            dc.w    0,0,0                           ; delay, event mask, menu
            dc.w    V8VidOpen-V8Drvr
            dc.w    0                               ; no prime
            dc.w    V8VidCtl-V8Drvr
            dc.w    V8VidStatus-V8Drvr
            dc.w    V8VidClose-V8Drvr
V8VidTitle:
            dc.b    23,'.Display_Video_Apple_V8'
            dc.w    0                               ; driver version
V8CLUTTbl:
            dc.w    $017F,$0080
            dc.w    $033F,$0040
            dc.w    $0F0F,$0010
            dc.w    $FF00,$0001
V8VidOpen:
            moveq   #$1C,D0
            _ResrvMem sys
            moveq   #$1C,D0
            _NewHandle sys,clear
            bne.w   .OpErrorC
            move.l  A0,($14,A1)
            _HLock
            movea.l (A0),A3
            movea.l UnivInfoPtr,A0
            adda.l  (A0),A0
            move.l  ($38,A0),($10,A3)
            movea.l UnivInfoPtr,A0
            adda.l  (8,A0),A0
            move.l  (4,A0),(A3)
            move.b  ($29,A1),($1A,A3)
            moveq   #$10,D0
            _NewPtrSysClear
            bne.w   .OpErrorB
            move.l  A0,(4,A3)
            bsr.w   V8EnableVGuts
            bne.w   .OpErrorB
            movea.l VIA2,A2
            move.b  ($10,A2),D0
            lsr.b   #3,D0
            andi.w  #7,D0
            move.w  D0,($18,A3)
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            move.b  ($29,A1),($32,A0)
            clr.b   ($33,A0)
            clr.b   ($34,A0)
            _sRsrcInfo
            move.b  #$40,($32,A0)
            _sFindStruct
            bne.b   .OpErrorA
            move.b  #$80,($32,A0)
            _sGetBlock
            bne.b   .OpErrorA
            movea.l (A0),A0
            move.l  A0,($C,A3)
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
.EndOpen:
            rts
.OpErrorA:
            lea     ($38,SP),SP
.OpErrorB:
            movea.l ($14,A1),A0
            _DisposHandle
.OpErrorC:
            moveq   #-$17,D0
            bra.b   .EndOpen
V8VidCtl:
            move.l  A0,-(SP)
            move.w  ($1A,A0),D0
            cmpi.w  #$80,D0
            bne.b   .L15
            bra.w   V8Goodbye
.L15:
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            movea.l (A3),A3
            cmpi.w  #9,D0
            bhi.b   V8CtlBad
            move.w  V8CtlJumpTbl(PC,D0.w*2),D0
            jmp     V8CtlJumpTbl(PC,D0.w)
V8CtlJumpTbl:
            dc.w    V8VidReset-V8CtlJumpTbl
            dc.w    V8CtlGood-V8CtlJumpTbl
            dc.w    V8SetVidMode-V8CtlJumpTbl
            dc.w    V8SetEntries-V8CtlJumpTbl
            dc.w    V8SetGamma-V8CtlJumpTbl
            dc.w    V8GrayPage-V8CtlJumpTbl
            dc.w    V8SetGray-V8CtlJumpTbl
            dc.w    V8SetInterrupt-V8CtlJumpTbl
            dc.w    V8DirectSetEntries-V8CtlJumpTbl
            dc.w    V8SetDefaultMode-V8CtlJumpTbl
V8CtlBad:
            moveq   #-$11,D0
            bra.b   V8CtlDone
V8CtlGood:
            moveq   #0,D0
V8CtlDone:
            movea.l (SP)+,A0
            bra.w   V8ExitDrvr
V8VidReset:
            move.w  #$80,(A2)
            move.w  #$80,($16,A3)
            move.w  #1,D1
            moveq   #0,D0
            move.w  D0,(6,A2)
            bsr.w   V8SetDepth
            move.l  (A3),(8,A2)
            bsr.w   V8GrayScreen
            bra.b   V8CtlGood
V8SetVidMode:
            move.w  (A2),D1
            bsr.w   V8ChkMode
            bne.b   V8CtlBad
            tst.w   (6,A2)
            bne.b   V8CtlBad
            move.w  (A2),D2
            cmp.w   ($16,A3),D2
            beq.b   .L24
            move.w  D2,($16,A3)
            movea.l (8,A3),A0
            move.w  (4,A0),D3
            move.w  (8,A0),D2
            lsr.w   #1,D2
            lea     ($C,A0),A0
            adda.w  D3,A0
            move.b  (0,A0,D2.w),D3
            move    SR,-(SP)
            moveq   #7,D2
            and.b   (SP),D2
            subq.b  #2,D2
            bge.b   .L22
            ori     #$200,SR
            andi    #$FAFF,SR
.L22:
            bsr.w   V8WaitVSync
            movea.l ($10,A3),A0
            addq.w  #1,A0
            clr.b   (-1,A0)
            move.w  #$2FF,D2
.L23:
            move.b  D3,(A0)
            dbra    D2,.L23
            move    (SP)+,SR
            bsr.w   V8SetDepth
.L24:
            move.l  (A3),(8,A2)
            bra.w   V8CtlGood
V8SetEntries:
            btst    #$A,($14,A3)
            bne.w   V8CtlBad
SEGuts:
            tst.l   (A2)
            beq.w   V8CtlBad
            movem.l D4-D7/A1/A4-A6,-(SP)
            move.w  ($14,A3),D5
            cmpi.w  #$FFFF,(4,A2)
            beq.b   .L27
            bset    #9,D5
            cmpi.w  #$83,($16,A3)
            blt.b   .L27
            bset    #$C,D5
.L27:
            movea.l (8,A3),A0
            move.w  (4,A0),D0
            lea     ($C,A0),A4
            adda.w  D0,A4
            movea.l A4,A5
            movea.l A4,A6
            move.w  ($A,A0),D7
            cmpi.w  #1,(6,A0)
            beq.b   .OneTbl
            move.w  (8,A0),D0
            move.w  D7,D1
            addq.w  #7,D1
            lsr.w   #3,D1
            mulu.w  D1,D0
            adda.w  D0,A5
            asl.w   #1,D0
            adda.w  D0,A6
.OneTbl:
            move.l  ($10,A3),D6
            move.w  ($16,A3),D1
            subi.w  #$80,D1
            lea     (V8CLUTTbl.w,PC,D1.w*4),A3
            move.w  (6,A2),D3
            cmp.b   (A3),D3
            bhi.w   V8BadExit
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
            swap    D4
            move.w  (4,A2),D4
.SetupLoop:
            move.w  (A1)+,D0
            btst    #$C,D5
            bne.b   .SLSeq
            btst    #9,D5
            beq.b   .IndexPresent
            move.w  D4,D0
            addq.w  #1,D4
.IndexPresent:
            mulu.w  (2,A3),D0
            add.b   (1,A3),D0
            move.b  D0,(A0)+
.SLSeq:
            move.w  (A1)+,D0
            move.w  (A1)+,D1
            move.w  (A1)+,D2
            tst.w   D5
            bpl.b   .NoGray
            btst    #$A,D5
            bne.b   .NoGray
            mulu.w  #$4CCC,D0
            mulu.w  #$970A,D1
            mulu.w  #$1C29,D2
            add.l   D1,D0
            add.l   D2,D0
            bfextu  D0{0:D7},D1
            move.w  D1,D0
            move.w  D1,D2
            bra.b   .WriteSP
.NoGray:
            bfextu  D0{16:D7},D0
            bfextu  D1{16:D7},D1
            bfextu  D2{16:D7},D2
.WriteSP:
            move.b  (0,A4,D0.w),(A0)+
            move.b  (0,A5,D1.w),(A0)+
            move.b  (0,A6,D2.w),(A0)+
            dbra    D3,.SetupLoop
            swap    D4
            move.w  (6,A2),D3
            movea.l D6,A3
            lea     (1,A3),A3
            move    SR,-(SP)
            moveq   #7,D0
            and.b   (SP),D0
            subq.b  #2,D0
            bge.b   .OK
            ori     #$200,SR
            andi    #$FAFF,SR
.OK:
            bsr.w   V8WaitVSync
            lea     (2,SP),A0
            btst    #$C,D5
            bne.b   .SeqWrite
.IndexWrite:
            move.b  (A0)+,(-1,A3)
            move.b  (A0)+,(A3)
            move.b  (A0)+,(A3)
            move.b  (A0)+,(A3)
            dbra    D3,.IndexWrite
            bra.w   SEDone
.SeqWrite:
            move.w  (4,A2),D0
            move.b  D0,(-1,A3)
.SeqLoop:
            move.b  (A0)+,(A3)
            move.b  (A0)+,(A3)
            move.b  (A0)+,(A3)
            dbra    D3,.SeqLoop
V8SEDone:
            move    (SP)+,SR
            adda.w  D4,SP
            movem.l (SP)+,D4-D7/A1/A4-A6
            bra.w   V8CtlGood
V8BadExit:
            addq.w  #4,SP
            movem.l (SP)+,D4-D7/A1/A4-A6
            bra.w   V8CtlBad
; V8SetGamma
V8SetGamma:
            move.l  (A2),D0
            beq.w   .L47
            movea.l D0,A2
            tst.w   (A2)
            bne.w   V8CtlBad
            tst.w   (2,A2)
            beq.b   .L42
            cmpi.w  #$1A,(2,A2)
            bne.w   V8CtlBad
            tst.w   (4,A2)
            beq.b   .L42
            move.w  ($C,A2),D0
            cmp.w   ($18,A3),D0
            beq.b   .L42
            addq.w  #1,D0
            bne.w   V8CtlBad
.L42:
            movea.l (8,A3),A0
            move.w  (4,A2),D0
            cmp.w   (4,A0),D0
            bne.b   .L43
            move.w  (6,A2),D0
            cmp.w   (6,A0),D0
            beq.b   .L44
            bgt.b   .L43
            _DisposPtr
            clr.l   (8,A3)
.L43:
            move.w  (8,A2),D0
            mulu.w  (6,A2),D0
            add.w   (4,A2),D0
            addi.w  #$C,D0
            _NewPtrSys
            bne.w   V8CtlBad
            move.l  (8,A3),D0
            move.l  A0,(8,A3)
            tst.l   D0
            beq.b   .L44
            movea.l D0,A0
            _DisposPtr
            movea.l (8,A3),A0
.L44:
            move.w  (6,A2),D0
            move.w  (4,A2),D1
            move.w  (8,A2),D2
            move.l  (A2)+,(A0)+
            move.l  (A2)+,(A0)+
            move.l  (A2)+,(A0)+
            mulu.w  D0,D2
            add.w   D1,D2
            subq.w  #1,D2
.L45:
            move.b  (A2)+,D0
            move.b  D0,(A0)+
            dbra    D2,.L45
            btst    #$A,($14,A3)
            beq.b   .L46
            bsr.w   V8DirectCLUTSet
.L46:
            bra.w   V8CtlGood
.L47:
            movea.l (8,A3),A0
            move.w  (4,A0),D0
            move.w  (6,A0),D2
            subq.w  #1,D2
            lea     ($C,A0),A0
            adda.w  D0,A0
.L48:
            move.w  #$FF,D0
.L49:
            move.b  D0,(0,A0,D0.w)
            dbra    D0,.L49
            dbra    D2,.L48
            bra.w   V8CtlGood
V8GrayPage:
            move.w  ($16,A3),D1
            move.w  D1,(A2)
            bsr.w   V8ChkMode
            bne.w   V8CtlBad
            move.w  (6,A2),D0
            bne.w   V8CtlBad
            bsr.w   V8GrayScreen
            btst    #$A,($14,A3)
            beq.b   .L51
            bsr.w   V8DirectCLUTSet
.L51:
            bra.w   V8CtlGood
V8SetGray:
            moveq   #0,D1
            bsr.b   sub_408FC2D6
            bra.w   V8CtlGood
sub_408FC2D6:
            move.b  (A2),D0
            bfins   D0,($14,A3){D1:1}
            rts
V8SetInterrupt:
            moveq   #1,D1
            bsr.b   sub_408FC2D6
            bne.b   .L1
            bsr.b   V8EnableVGuts
            bne.w   V8CtlBad
            bra.w   V8CtlGood
.L1:
            bsr.b   V8DisableVGuts
            bra.w   V8CtlGood
V8DisableVGuts:
            move    SR,-(SP)
            moveq   #7,D0
            and.b   (SP),D0
            subq.b  #2,D0
            bge.b   .L1
            ori     #$200,SR
            andi    #$FAFF,SR
.L1:
            bsr.w   V8WaitVSync
            movea.l VIA2,A0
            move.b  #$40,($12,A0)
            move    (SP)+,SR
            clr.w   D0
            movea.l (4,A3),A0
            _SIntRemove
            rts
V8EnableVGuts:
            movea.l (4,A3),A0
            lea     V8BeginIH,A2
            move.w  #6,(4,A0)
            move.l  A2,(8,A0)
            movea.l ($14,A1),A2
            movea.l (A2),A2
            move.l  A2,($C,A0)
            clr.w   D0
            _SIntInstall
            bne.b   .IntBad
            move.l  A0,-(SP)
            movea.l VIA2,A0
            move.b  #$C0,($12,A0)
            movea.l (SP)+,A0
            move.w  D0,D0
.IntBad:
            rts
V8DirectSetEntries:
            btst    #$A,($14,A3)
            beq.w   V8CtlBad
            cmpi.w  #$1F,(6,A2)
            bgt.w   V8CtlBad
            bra.w   SEGuts
V8SetDefaultMode:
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
            bra.w   V8CtlGood
V8Goodbye:
            move    SR,-(SP)
            moveq   #7,D2
            and.b   (SP),D2
            subq.b  #2,D2
            bge.b   .OK
            ori     #$200,SR
            andi    #$FAFF,SR
.OK:
            movea.l UnivInfoPtr,A0
            adda.l  (A0),A0
            movea.l ($38,A0),A0
            addq.w  #1,A0
            clr.b   (-1,A0)
            move.b  #$7F,D3
            move.w  #$701,D2
.Repeat:
            move.b  D3,(A0)
            dbra    D2,.Repeat
            move    (SP)+,SR
            bra.w   V8CtlGood
V8VidClose:
            movea.l ($14,A1),A3
            movea.l (A3),A3
            bsr.w   V8DisableVGuts
            movea.l (4,A3),A0
            _DisposPtr
            movea.l ($C,A3),A0
            _DisposPtr
            movea.l ($14,A1),A0
            _DisposHandle
            moveq   #0,D0
            rts
V8VidStatus:
            move.l  A0,-(SP)
            move.w  ($1A,A0),D0
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            movea.l (A3),A3
            cmpi.w  #9,D0
            bhi.b   V8StatBad
            lsl.w   #1,D0
            move.w  V8StatJumpTbl(PC,D0.w),D0
            jmp     V8StatJumpTbl(PC,D0.w)
V8StatJumpTbl:
            dc.w    V8StatBad-V8StatJumpTbl
            dc.w    V8StatBad-V8StatJumpTbl
            dc.w    V8GetMode-V8StatJumpTbl
            dc.w    V8GetEntries-V8StatJumpTbl
            dc.w    V8GetPage-V8StatJumpTbl
            dc.w    V8GetPageBase-V8StatJumpTbl
            dc.w    V8GetGray-V8StatJumpTbl
            dc.w    V8GetInterrupt-V8StatJumpTbl
            dc.w    V8GetGamma-V8StatJumpTbl
            dc.w    V8GetDefaultMode-V8StatJumpTbl
V8StatBad:
            moveq   #-$12,D0
            bra.b   V8StatDone
V8StatGood:
            moveq   #0,D0
V8StatDone:
            movea.l (SP)+,A0
            bra.w   V8ExitDrvr
V8GetMode:
            move.w  ($16,A3),(A2)
            clr.w   (6,A2)
            move.l  (A3),(8,A2)
            bra.b   V8StatGood
V8GetEntries:
            move.l  (A2),D0
            beq.w   VideoStatus.L2
            movem.l D2-D5/A1/A3-A4,-(SP)
            movea.l D0,A4
            lea     V8CLUTTbl,A0
            move.w  ($16,A3),D0
            subi.w  #$80,D0
            move.b  (0,A0,D0.w*4),D3
            move.b  (1,A0,D0.w*4),D4
            move.w  (2,A0,D0.w*4),D5
            move.w  (6,A2),D0
            move.w  D0,D2
            tst.w   (4,A2)
            bmi.b   V8GECom
            move.w  D0,D1
            add.w   (4,A2),D2
.L11:
            move.w  D2,(0,A4,D1.w*8)
            subq.w  #1,D2
            dbra    D1,.L11
V8GECom:
            movea.l ($10,A3),A1
            addq.w  #1,A1
            move    SR,-(SP)
            moveq   #7,D1
            and.b   (SP),D1
            subq.b  #2,D1
            bge.b   .OK
            ori     #$200,SR
            andi    #$FAFF,SR
.OK:
.Repeat:
            move.w  (A4)+,D1
            cmp.b   D3,D1
            bhi.b   .Until
            mulu.w  D5,D1
            add.b   D4,D1
            move.b  D1,(-1,A1)
            moveq   #2,D6
.CLUTLoop:
            move.b  (A1),D1
            move.b  D1,(A4)+
            move.b  D1,(A4)+
            dbra    D6,.CLUTLoop
.Until:
            dbra    D0,.Repeat
            move    (SP)+,SR
            movem.l (SP)+,D2-D5/A1/A3-A4
            bra.w   VideoStatus.L3
V8GetPage:
            move.w  (A2),D1
            move.w  D1,D2
            bsr.w   V8ChkMode
            bgt.w   V8StatBad
            move.w  #1,(6,A2)
            bra.w   V8StatGood
V8GetPageBase:
            tst.w   (6,A2)
            bne.w   V8StatBad
            move.l  (A3),(8,A2)
            bra.w   V8StatGood
V8GetGray:
            moveq   #0,D1
V8GetFlagCom:
            bfextu  ($14,A3){D1:1},D0
            move.b  D0,(A2)
            bra.w   V8StatGood
V8GetInterrupt:
            moveq   #1,D1
            bra.b   V8GetFlagCom
V8GetGamma:
            move.l  (8,A3),(A2)
            bra.w   V8StatGood
V8GetDefaultMode:
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            clr.b   ($33,A0)
            subq.w  #8,SP
            move.l  SP,(A0)
            _sReadPRAMrec
            move.b  (3,SP),(A2)
            lea     ($40,SP),SP
            bra.w   V8StatGood
V8ExitDrvr:
            btst    #9,(6,A0)
            beq.b   V8GoIODone
            rts
V8GoIODone:
            movea.l JIODone,A0
            jmp     (A0)
V8ChkMode:
            movem.l D0/D2-D3,-(SP)
            subi.w  #$80,D1
            move.b  ($1A,A3),D0
            bclr    #4,D0
            beq.b   .testDepth
            cmpi.b  #$B6,D0
            bne.b   .adjA2Em
            tst.w   D1
            bra.w   .ModeOut
.adjA2Em:
            bset    #2,D0
.testDepth:
            move.w  #2,D2
            move.b  D0,D3
            andi.b  #5,D3
            bne.b   .vRAMTest
            addq.w  #1,D2
.vRAMTest:
            btst    #3,D0
            bne.b   .ShowDown
            addq.w  #1,D2
.ShowDown:
            cmp.b   D2,D1
            bgt.b   .ModeBad
            cmp.w   D1,D1
.ModeBad:
            movem.l (SP)+,D0/D2-D3
.ModeOut:
            rts
V8WaitVSync:
            move.l  A0,-(SP)
            move.l  D0,-(SP)
            movea.l VIA2,A0
            move.b  #$40,(2,A0)
            addq.w  #2,A0
.L1:
            move.b  (A0),D0
            btst    #6,D0
            bne.b   .L1
            move.l  (SP)+,D0
            movea.l (SP)+,A0
            rts
V8SetDepth:
            movem.l D2-D3/A0-A1,-(SP)
            move.b  D1,D3
            move.b  ($1A,A3),D2
            andi.b  #$F7,D2
            cmpi.b  #$B2,D2
            bne.b   .L1
            addq.w  #1,D3
.L1:
            movea.l VIA2,A0
            move.b  ($10,A0),D2
            andi.b  #$F8,D2
            or.b    D3,D2
            move.b  D2,($10,A0)
            movea.l ($10,A3),A0
            move.b  (2,A0),D2
            andi.b  #$F8,D2
            or.b    D1,D2
            move.b  D2,(2,A0)
            move.w  (A2),($16,A3)
            cmpi.w  #$84,($16,A3)
            bne.b   .BitOff
            bset    #$A,($14,A3)
            bra.b   .Out
.BitOff:
            bclr    #$A,($14,A3)
.Out:
            movem.l (SP)+,D2-D3/A0-A1
            rts
V8GrayScreen:
            movem.l D0-D3/A0-A1,-(SP)
            lea     V8Pats,A1
            move.l  (0,A1,D1.w*4),D3
            moveq   #$17,D0
            and.b   ($1A,A3),D0
            cmpi.b  #2,D0
            bne.b   .L1
            lea     V8GSParms,A1
            bra.b   .L4
.L1:
            cmpi.b  #$12,D0
            bne.b   .L2
            lea     V8A2Parms,A1
            bra.b   .L4
.L2:
            cmpi.b  #$16,D0
            bne.b   .L3
            lea     V8A2Parms.L7,A1
            bra.b   .ItsOK
.L3:
            lea     V8HRvRAMParms,A1
.L4:
            btst    #3,($1A,A3)
            bne.b   .ItsOK
            lea     ($3A,A1),A1
.ItsOK:
            movea.l (A3),A0
            move.w  (A1)+,D0
.L6:
            move.w  (0,A1,D1.w*4),D2
.L7:
            move.l  D3,(A0)+
            dbra    D2,.L7
            adda.w  (2,A1,D1.w*4),A0
            not.l   D3
            dbra    D0,.L6
            movem.l (SP)+,D0-D3/A0-A1
            rts
V8Pats:
            dc.l    $AAAAAAAA,$CCCCCCCC,$F0F0F0F0,$FF00FF00,$0000FFFF
V8DirectCLUTSet:
            movem.l D0-D2/A0/A4-A6,-(SP)
            movea.l (8,A3),A0
            move.w  (4,A0),D0
            lea     ($C,A0),A4
            adda.w  D0,A4
            movea.l A4,A5
            movea.l A4,A6
            cmpi.w  #1,(6,A0)
            beq.b   .OneTbl
            move.w  ($A,A0),D1
            addq.w  #7,D1
            lsr.w   #3,D1
            mulu.w  (8,A0),D1
            adda.w  D1,A5
            asl.w   #1,D0
            adda.w  D1,A6
.OneTbl:
            movea.l ($10,A3),A0
            addq.w  #1,A0
            clr.b   (-1,A0)
            move.w  #$1F,D2
            move    SR,-(SP)
            moveq   #7,D0
            and.b   (SP),D0
            subq.b  #2,D0
            bge.b   .OK
            ori     #$200,SR
            andi    #$FAFF,SR
.OK:
            moveq   #0,D0
.Repeat:
            move.l  D0,D1
            swap    D1
            move.b  (0,A4,D1.w),(A0)
            move.b  (0,A5,D1.w),(A0)
            move.b  (0,A6,D1.w),(A0)
            addi.l  #$83900,D0
            dbra    D2,.Repeat
            move    (SP)+,SR
            movem.l (SP)+,D0-D2/A0/A4-A6
            rts
V8GSParms:
            dc.w    $017F,$000F,$01C0,$001F,$0180,$003F,$0100,$007F
            ds.b    6
V8HRvRAMParms:
            dc.w    $01DF,$0013,$01B0,$0027,$0160,$004F,$00C0
            ds.b    4
V8A2Parms:
            dc.w    $017F,$0010,$01BA,$0022,$0174,$0045,$00E8
            ds.b    4
            dc.w    $017F,$000F,$03C0,$001F,$0380,$003F,$0300,$007F
            dc.w    $0200,$00FF,0,$01DF,$0013,$03B0,$0027,$0360
            dc.w    $004F,$02C0,$009F,$0180,$017F,$0010,$03BA,$0022
            dc.w    $0374,$0045,$02E8,$008B,$01D0
.L7:
            dc.w    $01DF,$0013,0
V8BeginIH:
            dc.w    $2078,$0CEC,$117C,$0040,$0002,$4240,$2078,$0D28
            dc.b    $4E,$90,$70,$01,$4E,$75
