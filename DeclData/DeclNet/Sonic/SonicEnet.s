sSonicDrvrDir:
            dc.l    sSonicDrvrDir_End-sSonicDrvrDir ; sBlock size of the driver
ENET:
            dc.w    $4400                           ; dNeedLock|dCtlEnable
            dc.w    0,0,0                           ; delay, event mask, menu
            dc.w    Open-ENET
            dc.w    AnRTS-ENET
            dc.w    Control-ENET
            dc.w    AnRTS-ENET
            dc.w    Close-ENET
            dc.b    5,'.ENET'
.L4:
            dc.b    $01,$00,$60,$01,$00,$00,$05
            dc.b    '1.0b1AEclipse/Spike Ethernet Driver v1.0b1; '
            dc.b    $A9,$20
            dc.b    'Apple Computer, Inc. 1990'
Open:
            link.w  A6,#0
            move.l  A1,-(SP)
            move.l  #$766D2020,D0
            _Gestalt
            bne.b   .L5
            move.l  A0,D0
            beq.b   .L5
            bset    #5,($14,A1)
            bset    #0,(5,A1)
.L5:
            lea     AnRTS.L4,A3
            move.l  #$220,D0
            btst    #5,($14,A1)
            bne.b   .L6
            subi.l  #$A0,D0
.L6:
            _NewPtrSysClear
            bne.w   .L21
            move.l  A0,(A3)
            movea.l A0,A2
            move.w  #$A02E,D0
            _GetTrapAddress
            move.l  A0,($16A,A2)
            move.b  ENET.L4,(7,A1)
            move.l  A1,D0
            _StripAddress
            move.l  D0,(A2)
            clr.l   -(SP)
            move.l  #'eslt',-(SP)
            clr.w   -(SP)
            _GetResource
            move.l  (SP)+,D0
            beq.b   .L7
            movea.l D0,A0
            movea.l (A0),A0
            move.b  (A0),($28,A1)
.L7:
            move.w  #$5DC,($16,A2)
            subq.w  #4,SP
            move.l  #'eadr',-(SP)
            moveq   #0,D0
            move.b  ($28,A1),D0
            move.w  D0,-(SP)
            _GetResource
            move.l  (SP)+,D0
            beq.b   .L8
            movea.l D0,A0
            movea.l (A0),A0
            btst    #0,(A0)
            bne.b   .L8
            move.l  (A0)+,(4,A2)
            move.w  (A0)+,(8,A2)
.L8:
            moveq   #8,D2
            move.l  D2,D3
            clr.l   -(SP)
            move.l  #'ebfr',-(SP)
            moveq   #0,D0
            move.b  ($28,A1),D0
            move.w  D0,-(SP)
            _GetResource
            move.l  (SP)+,D0
            beq.b   .L9
            movea.l D0,A0
            movea.l (A0),A0
            move.w  (A0)+,D2
            btst    #5,($14,A1)
            bne.b   .L9
            move.w  (A0),D3
.L9:
            cmpi.w  #2,D3
            bcs.b   .L10
            move.l  #$D64,D0
            moveq   #$1C,D1
            mulu.w  D3,D1
            add.l   D1,D0
            lsl.l   #1,D0
            move.l  #$5EE,D1
            mulu.w  D3,D1
            add.l   D1,D0
            move.l  D0,D4
            move.l  D2,D1
            mulu.w  #$5FE,D1
            add.l   D1,D0
            move.l  D0,D5
            _NewPtrSysClear
            beq.b   .L11
            subq.l  #1,D2
            bhi.b   .L9
            moveq   #1,D2
            subq.l  #1,D3
            bhi.b   .L9
.L10:
            move.w  #$FFD7,D0
            bra.w   .L21
.L11:
            move.l  A1,-(SP)
            movea.l D5,A1
            moveq   #4,D0
            _MemoryDispatch
            movea.l (SP)+,A1
            bne.w   .L21
            move.l  D2,($178,A2)
            move.l  D1,D5
            move.l  A0,D0
            _StripAddress
            movea.l D0,A0
            move.l  D0,($152,A2)
            move.l  A0,($172,A2)
            move.l  D2,D0
            subq.w  #1,D0
            bra.b   .L13
.L12:
            pea     ($5F6,A0)
            move.l  (SP),(A0)
            movea.l (SP)+,A0
.L13:
            dbra    D0,.L12
            clr.l   (A0)
            lea     ($5F6,A0),A0
            move.l  A0,($17C,A2)
            movea.l ($172,A2),A1
            move.l  D2,D1
            bra.b   .L15
.L14:
            movem.l D1/A0,-(SP)
            move.l  #$5F6,-(SP)
            move.l  A1,-(SP)
            bsr.w   sub_408FE3BC
            movea.l (SP)+,A1
            addq.w  #4,SP
            movem.l (SP)+,D1/A0
            move.l  A1,(4,A0)
            move.l  D0,(A0)
            move.l  D0,($5F0,A1)
            lea     (8,A0),A0
            lea     ($5F6,A1),A1
.L15:
            dbra    D1,.L14
            lea     (4,A2),A1
            tst.l   (A1)
            bne.b   .L18
            tst.w   (4,A1)
            bne.b   .L18
            lea     ($50F08000).l,A0
            moveq   #0,D1
            moveq   #7,D0
.L16:
            move.b  (A0)+,D2
            eor.b   D2,D1
            dbra    D0,.L16
            cmpi.b  #$FF,D1
            bne.w   .L21
            addq.w  #6,A1
            lea     ($50F08000).l,A0
            moveq   #5,D2
.L17:
            move.b  (0,A0,D2.w),D0
            bsr.w   NormAddr
            move.b  D0,-(A1)
            dbra    D2,.L17
.L18:
            moveq   #-1,D0
            _StripAddress
            move.l  D0,($166,A2)
            suba.w  #$38,SP
            pea     sub_408FE3BC
            move.l  (SP)+,($34,SP)
            lea     ($50F0A000).l,A0
            moveq   #0,D0
            move.l  D0,($FC,A0)
            moveq   #3,D0
            bset    #5,D0
            bset    #$F,D0
            move.l  D0,($30,SP)
            pea     ($116,A2)
            move.l  (SP)+,($2C,SP)
            pea     sub_408FE3E8
            move.l  (SP)+,($28,SP)
            pea     sub_408FE3E0
            move.l  (SP)+,($24,SP)
            move.l  D3,($20,SP)
            move.l  D4,($1C,SP)
            move.l  ($152,A2),($18,SP)
            add.l   D5,($18,SP)
            move.l  A2,($14,SP)
            pea     sub_408FE6A2
            move.l  (SP)+,($10,SP)
            move.l  (A2),($C,SP)
            pea     sub_408FE846
            move.l  (SP)+,(8,SP)
            pea     sub_408FE3EE
            move.l  (SP)+,(4,SP)
            move.l  #$50F0A000,(SP)
            bsr.w   sub_408FEED0
            lea     ($38,SP),SP
            blt.w   .L21
            beq.b   .L19
            neg.l   D0
            move.l  D0,-(SP)
            movea.l ($152,A2),A0
            _GetPtrSize async
            add.l   (SP)+,D0
            _SetPtrSize sys
.L19:
            suba.w  #$A,SP
            move.l  #$FFFFFFFF,(6,SP)
            move.l  (6,A2),(2,SP)
            move.w  (4,A2),(SP)
            bsr.w   sub_408FF298
            lea     ($A,SP),SP
            pea     (4,A2)
            movea.l (A2),A1
            move.w  ($18,A1),D0
            move.l  D0,-(SP)
            lea     ($50F0A000).l,A3
            move.l  (8,A3),D0
            eori.w  #$E000,D0
            ori.w   #$200,D0
            move.l  D0,(8,A3)
            bsr.w   sub_408FF3C0
            beq.b   .L20
            move.l  (8,A3),D0
            eori.w  #$200,D0
            ori.w   #$400,D0
            move.l  D0,(8,A3)
            bsr.w   sub_408FF3C0
            beq.b   .L20
            move.l  (8,A3),D0
            eori.w  #$400,D0
            ori.w   #$600,D0
            move.l  D0,(8,A3)
            bsr.w   sub_408FF3C0
            beq.b   .L20
            move.l  (8,A3),D0
            eori.w  #$600,D0
            ori.w   #$E000,D0
            move.l  D0,(8,A3)
            exg     A2,A3
            bsr.w   sub_408FEB08
            move.l  (4,A2),D0
            eori.w  #3,D0
            ori.w   #$C,D0
            move.l  D0,(4,A2)
            bsr.w   sub_408FEAD4
            exg     A2,A3
            addq.w  #8,SP
            movea.l (SP)+,A1
            lea     ($158,A2),A0
            move.w  #1,(4,A0)
            pea     sub_408FE434
            move.l  (SP)+,(6,A0)
            move.w  #$7FFF,($A,A0)
            _VInstall
            moveq   #0,D0
            unlk    A6
            rts
.L20:
            addq.w  #8,SP
            bsr.w   Close
            movea.l (SP)+,A1
            moveq   #-1,D0
            bra.b   .L23
.L21:
            move.w  D0,D3
            movea.l (SP)+,A1
            tst.l   ($152,A2)
            beq.b   .L22
            movea.l ($152,A2),A0
            _DisposPtr
.L22:
            lea     AnRTS.L4,A3
            clr.l   (A3)
            move.w  D3,D0
.L23:
            cmpi.w  #$FFFF,D0
            bne.b   .L24
            moveq   #-$17,D0
.L24:
            tst.w   D0
            unlk    A6
            rts
NormAddr:
            movem.l D2,-(SP)
            clr.b   D1
            moveq   #7,D2
.L1:
            lsl.b   #1,D1
            lsr.b   #1,D0
            bcc.b   .L2
            addq.b  #1,D1
.L2:
            dbra    D2,.L1
            move.b  D1,D0
            movem.l (SP)+,D2
            rts
sub_408FE3BC:
            link.w  A6,#-$10
            move.l  (8,A6),(-$10,A6)
            move.l  ($C,A6),(-$C,A6)
            lea     (-$10,A6),A0
            lea     ($1).w,A1
            moveq   #5,D0
            _MemoryDispatch
            move.l  (-8,A6),D0
            unlk    A6
            rts
sub_408FE3E0:
            move    SR,D0
            move    #$2600,SR
            rts
sub_408FE3E8:
            move    (6,SP),SR
            rts
sub_408FE3EE:
            lea     AnRTS.L6,A0
            move.l  (4,SP),(A0)
            lea     AnRTS.L5,A0
            move.w  #6,(4,A0)
            pea     sub_408FE41E
            move.l  (SP)+,(8,A0)
            move.w  #$C8,(6,A0)
            movea.l AnRTS.L4,A1
            movea.l (A1),A1
            sub.l   D0,D0
            move.b  #9,D0
            _SIntInstall
            rts
sub_408FE41E:
            movem.l D1-D3/A0/A2,-(SP)
            movea.l AnRTS.L4,A2
            movea.l AnRTS.L6,A1
            jsr     (A1)
            movem.l (SP)+,D1-D3/A0/A2
            moveq   #-1,D0
            rts
sub_408FE434:
            move.w  #$7FFF,($A,A0)
            _StackSpace
            tst.l   D0
            bmi.b   .L1
            cmpi.l  #$200,D0
            bcc.b   .L3
.L1:
            move.w  #1,($A,A0)
.L2:
            rts
.L3:
            lea     (-$158,A0),A2
            bclr    #0,($156,A2)
            beq.b   .L2
            movea.l (A2),A1
            movea.l (8,A1),A0
            bra.b   Control.L3
Control:
            move.w  (6,A0),D0
            btst    #$A,D0
            beq.b   .L3
            _StackSpace
            tst.l   D0
            bmi.b   .L1
            cmpi.l  #$200,D0
            bcc.b   .L3
.L1:
            movea.l AnRTS.L4,A2
            bset    #0,($156,A2)
            move.w  #1,($162,A2)
.L2:
            moveq   #0,D0
            rts
.L3:
            move.w  ($1A,A0),D2
            subq.w  #1,D2
            beq.b   .L2
            moveq   #-$11,D0
            movea.l AnRTS.L4,A2
            subi.w  #$F4,D2
            blt.w   DoAttachPH.L6
            cmpi.w  #8,D2
            bgt.w   DoAttachPH.L6
            move.w  ($1C,A0),D1
            move.l  ($1E,A0),D3
            move.w  (.jmpTbl.w,PC,D2.w*2),D2
            jmp     (.jmpTbl.w,PC,D2.w)
.jmpTbl:
            dc.w    DoDelMulti-.jmpTbl
            dc.w    DoAddMulti-.jmpTbl
            dc.w    DoAttachPH-.jmpTbl
            dc.w    DoDetachPH-.jmpTbl
            dc.w    DoWrite-.jmpTbl
            dc.w    DoRead-.jmpTbl
            dc.w    DoRdCancel-.jmpTbl
            dc.w    DoGetInfo-.jmpTbl
            dc.w    DoAttachPH.ENETOK-.jmpTbl
DoAddMulti:
            moveq   #-$5B,D0
            btst    #8,D1
            beq.w   DoAttachPH.L6
            bsr.b   DoDelMulti.aE552
            bpl.b   .aE4F2
            moveq   #7,D2
.aE4E4:
            tst.b   ($DC,A2,D2.w*8)
            dbeq    D2,.aE4E4
            bne.w   DoAttachPH.L6
.aE4F2:
            move.l  D3,($D8,A2,D2.w*8)
            move.w  D1,($D6,A2,D2.w*8)
            addq.b  #1,($DC,A2,D2.w*8)
            cmpi.b  #1,($DC,A2,D2.w*8)
            bhi.w   DoAttachPH.ENETOK
            suba.w  #$A,SP
            move.l  #$FFFFFFFF,(6,SP)
            move.l  D3,(2,SP)
            move.w  D1,(SP)
            bsr.w   sub_408FF298
            lea     ($A,SP),SP
            bra.b   DoAttachPH.ENETOK
DoDelMulti:
            moveq   #-$5B,D0
            bsr.b   .aE552
            bmi.b   DoAttachPH.L6
            subq.b  #1,($DC,A2,D2.w*8)
            bne.b   DoAttachPH.ENETOK
            suba.w  #$A,SP
            clr.l   (6,SP)
            move.l  D3,(2,SP)
            move.w  D1,(SP)
            bsr.w   sub_408FF298
            lea     ($A,SP),SP
            bra.b   DoAttachPH.ENETOK
.aE552:
            moveq   #7,D2
.aE554:
            tst.b   ($DC,A2,D2.w*8)
            beq.b   .aE56C
            cmp.w   ($D6,A2,D2.w*8),D1
            bne.b   .aE56C
            cmp.l   ($D8,A2,D2.w*8),D3
            beq.b   .aE570
.aE56C:
            dbra    D2,.aE554
.aE570:
            tst.w   D2
            rts
DoAttachPH:
            and.l   ($166,A2),D3
            moveq   #-$5E,D0
            bsr.b   GetProt
            bpl.b   .L6
            moveq   #$F,D2
.L4:
            tst.b   ($26,A2,D2.w)
            dbeq    D2,.L4
            bne.b   .L6
            move.l  D3,($56,A2,D2.w*4)
            clr.l   ($96.w,A2,D2.w*4)
            move.w  D1,($36,A2,D2.w*2)
            st      ($26,A2,D2.w)
.ENETOK:
            clr.w   D0
.L6:
            movea.l (A2),A1
            move.l  JIODone,-(SP)
            rts
GetProt:
            moveq   #$F,D2
.L1:
            tst.b   ($26,A2,D2.w)
            beq.b   .L2
            cmp.w   ($36,A2,D2.w*2),D1
            beq.b   .L3
.L2:
            dbra    D2,.L1
.L3:
            tst.w   D2
            rts
DoDetachPH:
            moveq   #-$5E,D0
            bsr.b   GetProt
            bmi.b   DoAttachPH.L6
            clr.b   ($26,A2,D2.w)
            tst.l   ($56,A2,D2.w*4)
            bne.b   .L4
            bsr.b   AbortAll
.L4:
            bra.b   DoAttachPH.ENETOK
AbortAll:
            move.l  ($96.w,A2,D2.w*4),D1
            beq.b   .L1
            movea.l D1,A0
            move.l  (A0),($96.w,A2,D2.w*4)
            move.w  #$FBAF,D0
            bsr.w   CompleteReq
            bra.b   AbortAll
.L1:
            rts
DoWrite:
            move    SR,-(SP)
            move    #$2400,SR
            move.l  ($172,A2),D2
            bne.b   .L1
            st      ($176,A2)
            move    (SP)+,SR
            moveq   #0,D0
            rts
.L1:
            clr.b   ($176,A2)
            movea.l D2,A1
            move.l  (A1),($172,A2)
            move    (SP)+,SR
            move.l  A1,-(SP)
            movea.l D3,A0
            cmpi.w  #$E,(A0)
            bcs.b   .L4
            movea.l (2,A0),A0
            move.l  (4,A2),(6,A0)
            move.w  (8,A2),($A,A0)
            move.l  A4,-(SP)
            lea     ($5EE,A1),A3
            clr.w   (A3)
            movea.l D3,A4
.L2:
            moveq   #0,D0
            move.w  (A4)+,D0
            beq.b   .L3
            add.w   D0,(A3)
            movea.l (A4)+,A0
            movem.l D0/A1,-(SP)
            jsr     ([$16A.w,A2])
            movem.l (SP)+,D0/A1
            adda.l  D0,A1
            bra.b   .L2
.L3:
            movea.l (SP)+,A4
            move.l  (SP),D3
            addi.l  #$5EE,D3
            move.w  (A3),D1
            subi.w  #$E,D1
            cmp.w   ($16,A2),D1
            bls.b   .L5
.L4:
            movea.l (SP)+,A3
            move    SR,-(SP)
            move    #$2400,SR
            move.l  ($172,A2),(A3)
            move.l  A3,($172,A2)
            move    (SP)+,SR
            moveq   #-$5C,D0
            bra.w   DoAttachPH.L6
.L5:
            addq.w  #4,SP
            move.l  D3,-(SP)
            bsr.w   SONICXMIT
            addq.w  #4,SP
            beq.b   .L6
            bset    #0,($156,A2)
            move.w  #1,($162,A2)
            moveq   #0,D0
            rts
.L6:
            moveq   #0,D0
            movea.l (A2),A1
            movea.l JIODone,A0
            jmp     (A0)
sub_408FE6A2:
            movea.l AnRTS.L4,A0
            movea.l (A0),A1
            btst    #5,($14,A1)
            beq.b   sub_408FE6D2
            move.l  (4,SP),D0
            lea     sub_408FE6BC,A0
            _DeferUserFn
            rts
sub_408FE6BC:
            suba.w  #$C,SP
            move.l  AnRTS.L4,(8,SP)
            move.l  A0,(4,SP)
            addq.w  #4,SP
            bsr.b   sub_408FE6D2
            addq.w  #8,SP
            rts
sub_408FE6D2:
            movea.l (8,SP),A0
            movea.l (4,SP),A1
            movem.l D3/A2-A3,-(SP)
            move.l  ($14,A1),D0
            swap    D0
            move.l  ($10,A1),D1
            move.w  D1,D0
            movea.l D0,A1
            movea.l ($17C,A0),A2
            move.l  ($178,A0),D0
            subq.w  #1,D0
.L1:
            cmpa.l  (A2),A1
            addq.w  #8,A2
            dbeq    D0,.L1
            bne.b   .L2
            movea.l (-4,A2),A1
            move    SR,-(SP)
            move    #$2400,SR
            move.l  ($172,A0),(A1)
            move.l  A1,($172,A0)
            move    (SP)+,SR
            tst.b   ($176,A0)
            beq.b   .L2
            movea.l A0,A2
            movea.l (A2),A1
            movea.l (8,A1),A0
            move.l  ($1E,A0),D3
            bsr.w   DoWrite
.L2:
            movem.l (SP)+,D3/A2-A3
            rts
DoRead:
            moveq   #-$5E,D0
            bsr.w   GetProt
            bmi.w   DoAttachPH.L6
            tst.l   ($56,A2,D2.w*4)
            bne.w   DoAttachPH.L6
            move.w  #$F3E3,D0
            cmpi.w  #$E,($22,A0)
            bcs.w   DoAttachPH.L6
            lea     ($96.w,A2,D2.w*4),A3
            move    SR,-(SP)
            move    #$2400,SR
.L3:
            tst.l   (A3)
            beq.b   .L4
            movea.l (A3),A3
            bra.b   .L3
.L4:
            exg     D0,A0
            and.l   ($166,A2),D0
            exg     D0,A0
            move.l  A0,(A3)
            bclr    #7,(5,A1)
            move.l  (A0),(8,A1)
            bne.b   .L5
            clr.l   ($C,A1)
.L5:
            clr.l   (A0)
            move.l  (8,A1),D0
            beq.b   .L6
            bset    #7,(5,A1)
            move    (SP)+,SR
            movea.l D0,A0
            moveq   #0,D0
            bsr.w   Control
            moveq   #0,D0
            rts
.L6:
            move    (SP)+,SR
            rts
DoRdCancel:
            move.w  #$FBB2,D0
            and.l   ($166,A2),D3
            movea.l D3,A1
            move.w  ($1C,A1),D1
            bsr.w   GetProt
            bmi.b   .L10
            tst.l   ($56,A2,D2.w*4)
            bne.b   .L10
            lea     ($96.w,A2,D2.w*4),A3
            move    SR,-(SP)
            move    #$2400,SR
.L7:
            move.l  (A3),D3
            and.l   ($166,A2),D3
            beq.b   .L9
            sub.l   A1,D3
            beq.b   .L8
            movea.l (A3),A3
            bra.b   .L7
.L8:
            move.l  (A1),(A3)
            move    (SP)+,SR
            movea.l A1,A0
            move.w  #$FBAF,D0
            bsr.b   CompleteReq
            bra.w   DoAttachPH.ENETOK
.L9:
            move    (SP)+,SR
.L10:
            bra.w   DoAttachPH.L6
CompleteReq:
            move.w  D0,($10,A0)
            movem.l D1-D3/A0-A3,-(SP)
            move.l  ($C,A0),D1
            beq.b   .L1
            movea.l D1,A1
            tst.w   D0
            jsr     (A1)
.L1:
            movem.l (SP)+,D1-D3/A0-A3
            rts
DoGetInfo:
            and.l   ($166,A2),D3
            movea.l A0,A3
            moveq   #0,D0
            move.w  ($22,A3),D0
            cmpi.w  #$12,D0
            bls.b   .L2
            moveq   #$12,D0
.L2:
            movea.l D3,A1
            lea     (4,A2),A0
            pea     (0,A1,D0.l)
            move.l  D0,-(SP)
            _BlockMove
            move.w  ($22,A3),D0
            sub.l   (SP)+,D0
            movea.l (SP)+,A1
            bls.w   DoAttachPH.ENETOK
            cmpi.l  #$3C,D0
            bls.b   .L3
            moveq   #$3C,D0
.L3:
            lea     ($116,A2),A0
            _BlockMove
            bra.w   DoAttachPH.ENETOK
sub_408FE846:
            movea.l AnRTS.L4,A1
            movea.l (A1),A1
            btst    #5,($14,A1)
            beq.b   sub_408FE896
            movea.l AnRTS.L4,A0
            lea     ($16C,A0),A1
            moveq   #7,D0
.L1:
            lea     ($14,A1),A1
            tst.l   (A1)
            dbeq    D0,.L1
            bne.b   sub_408FE896
            pea     (A1)
            lea     (8,SP),A0
            moveq   #$14,D0
            _BlockMove
            move.l  (SP)+,D0
            lea     sub_408FE87E,A0
            _DeferUserFn
            rts
sub_408FE87E:
            move.l  A0,-(SP)
            suba.w  #$14,SP
            movea.l SP,A1
            moveq   #$14,D0
            _BlockMove
            bsr.b   sub_408FE896
            lea     ($14,SP),SP
            movea.l (SP)+,A0
            clr.l   (A0)
            rts
sub_408FE896:
            link.w  A6,#0
            movem.l D3/A2-A5,-(SP)
            movea.l AnRTS.L4,A2
            move.l  ($18,A6),($16E,A2)
            movea.l ($10,A6),A0
            move.l  (8,A6),D1
            btst    #0,D1
            beq.b   .L4
            move.l  ($C,A6),D1
            subq.w  #4,D1
            lea     ($18,A2),A3
            moveq   #6,D0
.L1:
            move.w  (A0)+,(A3)+
            dbra    D0,.L1
            subi.w  #$E,D1
            move.w  (-2,A3),D0
            cmpi.w  #$5DC,D0
            bhi.b   .L6
            clr.w   D0
            exg     D0,D1
            bsr.w   GetProt
            exg     D0,D1
            bmi.b   .L4
            move.w  (-2,A3),D0
.L2:
            lea     .L7,A4
            lea     .L8,A5
            move.l  ($56,A2,D2.w*4),D3
            beq.b   .L3
            movea.l D3,A5
.L3:
            jsr     (A5)
.L4:
            movea.l AnRTS.L4,A2
            move.l  ($16E,A2),D0
            beq.b   .L5
            move.l  D0,-(SP)
            bsr.w   SONICFREEBUFF
            addq.w  #4,SP
.L5:
            movem.l (SP)+,D3/A2-A5
            unlk    A6
            rts
.L6:
            exg     D0,D1
            bsr.w   GetProt
            exg     D0,D1
            bmi.b   .L4
            bra.b   .L2
.L15:
            movem.l D0-D2/A2,-(SP)
            movea.l AnRTS.L4,A2
            move.l  ($16E,A2),-(SP)
            clr.l   ($16E,A2)
            bsr.w   SONICFREEBUFF
            addq.w  #4,SP
            movem.l (SP)+,D0-D2/A2
            tst.w   D0
            rts
.L7:
            bra.b   .L12
            move.w  D3,D0
            sub.w   D1,D0
            tst.w   D3
            beq.b   .L13
            bsr.b   .L14
.L13:
            move.w  D0,D3
            moveq   #0,D0
            bra.b   .L15
.L12:
            cmp.w   D3,D1
            bcs.b   .L16
            bsr.b   .L14
            tst.w   D3
            beq.b   .L17
.L16:
            moveq   #-$5C,D0
            bra.b   .L15
.L17:
            rts
.L8:
            move.l  ($96.w,A2,D2.w*4),D0
            beq.b   .L10
            movea.l D0,A5
            move.l  (A5),($96.w,A2,D2.w*4)
            move.l  D0,D2
            movea.l ($1E,A5),A3
            move.w  ($22,A5),D3
            subi.w  #$E,D3
            lea     ($18,A2),A5
            move.l  (A5)+,(A3)+
            move.l  (A5)+,(A3)+
            move.l  (A5)+,(A3)+
            move.w  (A5)+,(A3)+
            jsr     (2,A4)
            movea.l D2,A0
            move.w  ($22,A0),D1
            sub.w   D3,D1
            move.w  D1,($24,A0)
            tst.w   D3
            bpl.b   .L9
            move.w  #$F3E3,D0
.L9:
            bra.w   CompleteReq
.L10:
            moveq   #0,D3
            jmp     (2,A4)
.L14:
            movem.l D0/D2/A1-A2,-(SP)
            movea.l AnRTS.L4,A2
            exg     D0,A3
            and.l   ($166,A2),D0
            exg     D0,A3
            movea.l A3,A1
            moveq   #0,D0
            move.w  D3,D0
            cmp.w   D1,D3
            bls.b   .L11
            move.w  D1,D0
.L11:
            sub.w   D0,D1
            sub.w   D0,D3
            adda.w  D0,A3
            move.l  D1,-(SP)
            move.l  A0,-(SP)
            move.l  D0,-(SP)
            jsr     ([$16A.w,A2])
            movea.l (SP)+,A0
            adda.l  (SP)+,A0
            move.l  (SP)+,D1
            movem.l (SP)+,D0/D2/A1-A2
            rts
Close:
            movea.l AnRTS.L4,A2
            bsr.w   sub_408FF152
            movea.l ($152,A2),A0
            _DisposPtr
            moveq   #$F,D2
.L1:
            tst.b   ($26,A2,D2.w)
            beq.b   .L2
            tst.l   ($56,A2,D2.w*4)
            bne.b   .L2
            bsr.w   AbortAll
.L2:
            dbra    D2,.L1
            lea     AnRTS.L5,A0
            moveq   #0,D0
            movea.l (A2),A1
            move.b  #9,D0
            _SIntRemove
            lea     ($158,A2),A0
            tst.l   (6,A0)
            beq.b   .L3
            _VRemove
.L3:
            lea     AnRTS.L4,A2
            clr.l   (A2)
            moveq   #0,D0
AnRTS:
            rts
.L4:
            ds.b    4
.L5:
            ds.b    16
.L6:
            ds.b    4
.L7:
            ds.b    4
.L8:
            ds.b    4
.L9:
            ds.b    4
.L10:
            ds.b    4
.L11:
            ds.b    4
.L12:
            ds.b    4
.L13:
            ds.b    4
.L14:
            ds.b    4
.L15:
            ds.b    4
.L16:
            ds.b    4
.L17:
            ds.b    4
.L18:
            ds.b    4
.L19:
            ds.b    4
.L20:
            ds.b    4
.L21:
            ds.b    4
.L22:
            ds.b    4
.L23:
            ds.b    4
.L24:
            ds.b    4
.L25:
            ds.b    4
.L26:
            ds.b    4
.L27:
            ds.b    4
.L28:
            ds.b    4
.L29:
            ds.b    4
.L30:
            ds.b    4
.L31:
            ds.b    4
.L32:
            ds.b    4
.L33:
            ds.b    4
.L34:
            ds.b    8
sub_408FEAB8:
            move.l  #$F080,($A4,A2)
            move.l  #$2FA,($A8,A2)
            move.l  #$80,D0
            move.l  D0,($14,A2)
            rts
sub_408FEAD4:
            moveq   #0,D0
            move.l  D0,(A2)
.L1:
            move.l  (A2),D0
            btst    #7,D0
            bne.b   .L1
            move.l  #$F080,($A4,A2)
            move.l  #$2FA,($A8,A2)
            move.l  #$80,D0
            move.l  D0,($14,A2)
            moveq   #$28,D0
            move.l  D0,(A2)
.L2:
            move.l  (A2),D0
            btst    #2,D0
            bne.b   .L2
            rts
sub_408FEB08:
            moveq   #4,D0
            move.l  D0,(A2)
.L1:
            move.l  (A2),D0
            btst    #3,D0
            bne.b   .L1
.L2:
            move.l  (A2),D0
            eori.w  #$24,D0
            bne.b   .L2
            bset    #7,D0
            move.l  D0,(A2)
            rts
sub_408FEB24:
            sub.l   D1,D1
            bset    D0,D1
            move.l  D1,(A2)
.L1:
            move.l  (A2),D1
            btst    D0,D1
            bne.b   .L1
            rts
sub_408FEB32:
            move.l  A2,-(SP)
            sub.l   D0,D0
            move.l  D0,(A1)
            moveq   #1,D0
            move.l  D0,($14,A1)
            moveq   #-1,D0
            move.l  D0,($18,A1)
            lea     AnRTS.L29,A0
            movea.l (A0),A2
            move.l  A1,(A0)
            move.l  A1,D0
            sub.l   AnRTS.L20,D0
            add.l   AnRTS.L21,D0
            move.l  D0,($14,A2)
            lea     AnRTS.L28,A0
            tst.l   (A0)
            bne.b   .L1
            move.l  A1,(A0)
.L1:
            movea.l (SP)+,A2
            rts
SONICFREEBUFF:
            movea.l AnRTS.L31,A0
            jsr     (A0)
            movea.l (4,SP),A1
            move.l  A2,-(SP)
            move.l  D0,-(SP)
            st      (4,A1)
            lea     AnRTS.L34,A2
            cmpa.l  (A2),A1
            bne.b   .L3
.L1:
            tst.b   (4,A1)
            beq.b   .L2
            move.l  (A1),(A2)
            bsr.b   sub_408FEBA6
            move.l  (A2),D0
            beq.b   .L2
            movea.l D0,A1
            bra.b   .L1
.L2:
            tst.l   (A2)+
            bne.b   .L3
            clr.l   (A2)
.L3:
            movea.l AnRTS.L32,A0
            jsr     (A0)
            addq.w  #4,SP
            movea.l (SP)+,A2
            rts
sub_408FEBA6:
            move.l  ($18,A1),D0
            tst.w   D0
            beq.w   sub_408FEB32
            lea     AnRTS.L30,A0
            move.l  (A0),(A1)
            move.l  A1,(A0)
            rts
sub_408FEBBA:
            movem.l A2-A3,-(SP)
.L1:
            movea.l AnRTS.L7,A2
            move.l  ($14,A2),D0
            move.w  D0,D1
            move.w  #$400,D2
            and.w   D2,D0
            beq.b   .L2
            move.l  D2,($14,A2)
            bsr.w   sub_408FEDBA
            bra.b   .L1
.L2:
            move.w  #$200,D2
            and.w   D2,D1
            beq.b   .L3
            move.l  D2,($14,A2)
            bsr.w   sub_408FEC8E
            bra.b   .L1
.L3:
            move.l  ($14,A2),D0
            andi.w  #$46B1,D0
            beq.b   .L5
            moveq   #$F,D1
.L4:
            btst    D1,D0
            dbne    D1,.L4
            sub.l   D2,D2
            bset    D1,D2
            add.w   D1,D1
            lea     IntTable,A0
            adda.w  (0,A0,D1.w),A0
            move.l  D2,($14,A2)
            jsr     (A0)
            bra.b   .L1
.L5:
            movem.l (SP)+,A2-A3
            rts
IntTable:
            dc.w    .RFO-IntTable
            dc.w    .MP-IntTable
            dc.w    .FAE-IntTable
            dc.w    .CRC-IntTable
            dc.w    .RBAE-IntTable
            dc.w    .RBE-IntTable
            dc.w    .RDE-IntTable
            dc.w    .TC-IntTable
            dc.w    .TXER-IntTable
            dc.w    sub_408FEC8E.TXDN-IntTable
            dc.w    sub_408FEDBA.PKTRX-IntTable
            dc.w    sub_408FEDBA.PINT-IntTable
            dc.w    sub_408FEDBA.LCD-IntTable
            dc.w    sub_408FEDBA.HBL-IntTable
            dc.w    sub_408FEDBA.Reserved-IntTable
            dc.w    sub_408FEDBA.Reserved-IntTable
.RFO:
            movea.l AnRTS.L33,A0
            addq.l  #1,($38,A0)
            rts
.MP:
            rts
.FAE:
            rts
.CRC:
            rts
.RBAE:
            bra.b   .RFO
.RBE:
            bra.b   .RFO
.RDE:
            rts
.TC:
            move.l  ($A0,A2),D0
            cmpi.w  #3,D0
            bhi.b   .L1
            move.l  AnRTS.L28,D0
            beq.w   sub_408FEAB8
            move.l  ($38,A2),D0
            btst    #0,D0
            beq.w   sub_408FEAB8
            move.l  ($14,A2),D0
            btst    #$A,D0
            bne.w   sub_408FEAB8
            move.l  (A2),-(SP)
            move.l  #$80,D0
            move.l  D0,(A2)
            bsr.w   sub_408FEAD4
            move.l  (SP)+,(A2)
.L1:
            rts
.TXER:
            rts
sub_408FEC8E:
.TXDN:
            lea     AnRTS.L26,A0
            move.l  ($14,A2),D0
            andi.w  #$100,D0
            beq.b   .L1
            move.l  D0,($14,A2)
            addq.l  #1,(A0)
            cmpi.l  #4,(A0)
            bcs.b   .L1
            move.l  ($1C,A2),D0
            btst    #0,D0
            bne.b   .L1
            moveq   #2,D0
            move.l  D0,(A2)
            rts
.L1:
            clr.l   (A0)
            movea.l AnRTS.L31,A1
            jsr     (A1)
            move.l  D0,-(SP)
            lea     AnRTS.L8,A0
            movea.l (A0),A3
            lea     AnRTS.L11,A1
            move.l  (A1),(A0)
            beq.b   .L2
            clr.l   (A1)
            move.l  (A0),D0
            sub.l   AnRTS.L9,D0
            add.l   AnRTS.L10,D0
            move.l  D0,($1C,A2)
            moveq   #2,D0
            move.l  D0,(A2)
.L2:
            movea.l AnRTS.L32,A0
            jsr     (A0)
.L3:
            move.l  AnRTS.L24,-(SP)
            movem.l A3,-(SP)
            movea.l AnRTS.L25,A0
            jsr     (A0)
            addq.w  #8,SP
            move.l  (A3),D0
            andi.w  #$F800,D0
            movea.l AnRTS.L33,A0
            cmpi.w  #$800,D0
            bcs.b   .L6
            bhi.b   .L4
            addq.l  #1,(4,A0)
            bra.b   .L5
.L4:
            addq.l  #1,(8,A0)
.L5:
            addq.l  #1,($C,A0)
.L6:
            move.l  (A3),D1
            cmpi.w  #1,D1
            bne.b   .L7
            addq.l  #1,(A0)
            bra.b   .L13
.L7:
            btst    #0,D1
            beq.b   .L8
            addq.l  #1,(A0)
            btst    #9,D1
            beq.b   .L8
            addq.l  #1,($10,A0)
.L8:
            btst    #5,D1
            beq.b   .L9
            addq.l  #1,($14,A0)
.L9:
            btst    #6,D1
            beq.b   .L10
            addq.l  #1,($18,A0)
.L10:
            btst    #$A,D1
            beq.b   .L11
            addq.l  #1,($1C,A0)
.L11:
            btst    #2,D1
            bne.b   .L12
            btst    #1,D1
            beq.b   .L13
.L12:
            addq.l  #1,($20,A0)
.L13:
            movea.l AnRTS.L31,A1
            jsr     (A1)
            move.l  ($C,A3),D0
            add.w   D0,D0
            move.w  D0,-(SP)
            add.w   D0,D0
            add.w   (SP)+,D0
            add.w   D0,D0
            lea     AnRTS.L12,A0
            move.l  (A0),(A3)
            move.l  A3,(A0)
            lea     ($10,A3),A3
            lea     (0,A3,D0.w),A3
            move.l  (A3),D0
            btst    #0,D0
            bne.b   .L14
            move.l  ($18,A2),D1
            swap    D1
            move.w  D0,D1
            sub.l   AnRTS.L10,D1
            add.l   AnRTS.L9,D1
            movea.l D1,A3
            movea.l AnRTS.L32,A1
            jsr     (A1)
            bra.w   .L3
.L14:
            movea.l AnRTS.L32,A1
            jsr     (A1)
            addq.w  #4,SP
            rts
sub_408FEDBA:
.PKTRX:
            move.l  AnRTS.L30,D0
            beq.b   .L3
            lea     AnRTS.L30,A3
            movea.l D0,A1
.L1:
            move.l  (A1),D1
            move.l  ($18,A1),D0
            tst.w   D0
            bmi.b   .L2
            bsr.w   sub_408FEB32
            move.l  D1,(A3)
            movea.l A3,A1
.L2:
            movea.l A1,A3
            movea.l D1,A1
            tst.l   D1
            bne.b   .L1
.L3:
            move.l  AnRTS.L28,D0
            beq.w   .L10
            movea.l D0,A3
            move.l  (A3),D0
            tst.w   D0
            beq.w   .L10
            move.l  A3,-(SP)
            move.l  AnRTS.L22,-(SP)
            move.l  ($C,A3),D0
            swap    D0
            move.l  (8,A3),D1
            move.w  D1,D0
            sub.l   AnRTS.L18,D0
            add.l   AnRTS.L17,D0
            move.l  D0,-(SP)
            sub.l   D0,D0
            move.l  (4,A3),D0
            move.l  D0,-(SP)
            sub.l   D0,D0
            move.l  (A3),D0
            move.l  D0,-(SP)
            sub.l   D1,D1
            move.l  ($14,A3),D2
            btst    #0,D2
            bne.b   .L4
            move.l  ($34,A2),D1
            swap    D1
            move.w  D2,D1
            sub.l   AnRTS.L21,D1
            add.l   AnRTS.L20,D1
.L4:
            lea     AnRTS.L34,A1
            clr.l   (A3)
            clr.b   (4,A3)
            tst.l   (A1)+
            bne.b   .L5
            move.l  A3,(A1)
            move.l  A3,-(A1)
            bra.b   .L6
.L5:
            movea.l (A1),A0
            move.l  A3,(A0)
            move.l  A3,(A1)
.L6:
            movea.l D1,A3
            lea     AnRTS.L28,A0
            move.l  A3,(A0)
            movea.l AnRTS.L23,A0
            jsr     (A0)
            move.l  (SP)+,D1
            lea     ($10,SP),SP
            movea.l AnRTS.L33,A0
            move.w  #1,D0
            and.w   D1,D0
            beq.b   .L8
            addq.l  #1,($24,A0)
            move.w  #$100,D0
            and.w   D1,D0
            beq.b   .L7
            addq.l  #1,($28,A0)
.L7:
            andi.w  #$80,D1
            beq.w   .L3
            addq.l  #1,($2C,A0)
            bra.w   .L3
.L8:
            btst    #3,D1
            beq.b   .L9
            addq.l  #1,($30,A0)
.L9:
            btst    #2,D1
            beq.w   .L3
            addq.l  #1,($34,A0)
            bra.w   .L3
.L10:
            move.l  #$F080,($A4,A2)
            move.l  #$2FA,($A8,A2)
            move.l  #$80,D0
            move.l  D0,($14,A2)
            rts
.PINT:
            rts
.LCD:
            rts
.HBL:
            rts
.Reserved:
            rts
sub_408FEED0:
            link.w  A6,#0
            move.l  A2,-(SP)
            moveq   #-1,D0
            cmpi.l  #$1978,($24,A6)
            bcs.w   .L9
            lea     AnRTS.L7,A1
            movea.l (8,A6),A2
            move.l  A2,(A1)
            lea     AnRTS.L23,A0
            move.l  ($10,A6),(A0)
            lea     AnRTS.L22,A0
            move.l  ($14,A6),(A0)
            lea     AnRTS.L25,A0
            move.l  ($18,A6),(A0)
            lea     AnRTS.L24,A0
            move.l  ($1C,A6),(A0)
            lea     AnRTS.L31,A0
            move.l  ($2C,A6),(A0)
            lea     AnRTS.L32,A0
            move.l  ($30,A6),(A0)
            lea     AnRTS.L33,A0
            move.l  ($34,A6),(A0)
            sub.l   D0,D0
            move.l  D0,($10,A2)
            bset    #7,D0
            move.l  D0,(A2)
            pea     sub_408FEBBA
            movea.l ($C,A6),A0
            jsr     (A0)
            addq.w  #4,SP
            move.l  ($38,A6),D0
            move.l  D0,(4,A2)
            sub.l   D0,D0
            bset    #$F,D0
            move.l  ($A0,A2),D1
            cmpi.w  #3,D1
            bls.b   .L1
            bset    #$E,D0
.L1:
            bset    #$D,D0
            move.l  D0,(8,A2)
            move.l  ($28,A6),D0
            mulu.w  #$1C,D0
            addi.l  #$D64,D0
            add.l   ($20,A6),D0
            subq.l  #1,D0
            clr.w   D0
            move.l  ($20,A6),D1
            clr.w   D1
            cmp.l   D1,D0
            beq.b   .L2
            addi.l  #$10000,D1
            sub.l   ($20,A6),D1
            add.l   D1,($20,A6)
            sub.l   D1,($24,A6)
.L2:
            move.l  #$D40,D0
            lea     AnRTS.L12,A1
            move.l  ($20,A6),(A1)
            lea     AnRTS.L8,A1
            bsr.w   sub_408FF130
            movea.l ($20,A6),A1
            move.l  A1,D1
            sub.l   AnRTS.L9,D1
            add.l   AnRTS.L10,D1
            swap    D1
            move.l  D1,($18,A2)
            add.l   D0,($20,A6)
            sub.l   D0,($24,A6)
            moveq   #$E,D1
.L3:
            pea     ($D4,A1)
            move.l  (SP),(A1)
            movea.l (SP)+,A1
            dbra    D1,.L3
            moveq   #$24,D0
            lea     AnRTS.L13,A1
            move.l  ($20,A6),(A1)
            bsr.w   sub_408FF130
            move.l  ($20,A6),D1
            sub.l   AnRTS.L14,D1
            add.l   AnRTS.L15,D1
            swap    D1
            move.l  D1,($50,A2)
            add.l   D0,($20,A6)
            sub.l   D0,($24,A6)
            move.l  ($24,A6),D0
            divu.w  #$60A,D0
            ext.l   D0
            cmp.l   ($28,A6),D0
            bls.b   .L4
            move.l  ($28,A6),D0
.L4:
            lea     AnRTS.L27,A1
            move.l  D0,(A1)
            lea     AnRTS.L19,A1
            move.l  ($20,A6),(A1)
            bsr.w   sub_408FF130
            lea     AnRTS.L28,A1
            move.l  ($20,A6),(A1)
            move.l  AnRTS.L27,D0
            move.l  D0,D1
            mulu.w  #$1C,D1
            add.l   D1,($20,A6)
            sub.l   D1,($24,A6)
            subq.l  #1,D0
            movea.l AnRTS.L19,A0
.L5:
            tst.l   D0
            bne.b   .L6
            sub.l   D1,D1
            bset    #0,D1
            bra.b   .L7
.L6:
            pea     ($1C,A0)
            move.l  (SP)+,D1
            sub.l   AnRTS.L20,D1
            add.l   AnRTS.L21,D1
.L7:
            move.l  D1,($14,A0)
            moveq   #-1,D1
            move.l  D1,($18,A0)
            lea     ($1C,A0),A0
            dbra    D0,.L5
            pea     (-$1C,A0)
            lea     AnRTS.L29,A1
            move.l  (SP)+,(A1)
            move.l  AnRTS.L27,D0
            mulu.w  #$5EE,D0
            lea     AnRTS.L16,A1
            move.l  ($20,A6),(A1)
            bsr.w   sub_408FF130
            add.l   D0,($20,A6)
            sub.l   D0,($24,A6)
            movea.l AnRTS.L13,A0
            lea     ($14,A0),A1
            pea     (A1)
            move.l  A1,D0
            sub.l   AnRTS.L14,D0
            add.l   AnRTS.L15,D0
            move.l  D0,($5C,A2)
            move.l  D0,($54,A2)
            addi.w  #$10,D0
            move.l  D0,($58,A2)
            sub.l   D0,D0
            move.l  D0,($60,A2)
            move.l  AnRTS.L16,D0
            sub.l   AnRTS.L17,D0
            add.l   AnRTS.L18,D0
            movea.l (SP)+,A1
            move.l  D0,(A1)
            swap    D0
            move.l  D0,(4,A1)
            move.l  AnRTS.L27,D1
            mulu.w  #$2F7,D1
            move.l  D1,(8,A1)
            swap    D1
            move.l  D1,($C,A1)
            moveq   #-1,D0
            move.l  D0,($14,A2)
            bsr.w   sub_408FEAB8
            sub.l   D0,D0
            move.l  D0,(A2)
.L8:
            move.l  (A2),D0
            btst    #7,D0
            bne.b   .L8
            moveq   #8,D0
            bsr.w   sub_408FEB24
            move.l  AnRTS.L19,D0
            sub.l   AnRTS.L20,D0
            add.l   AnRTS.L21,D0
            move.l  D0,($38,A2)
            swap    D0
            move.l  D0,($34,A2)
            bsr.w   sub_408FEAD4
            move.l  #$46B1,D0
            move.l  D0,($10,A2)
            move.l  ($24,A6),D0
.L9:
            movea.l (SP)+,A2
            unlk    A6
            rts
sub_408FF130:
            move.l  D0,-(SP)
            move.l  A1,-(SP)
            move.l  D0,-(SP)
            move.l  ($20,A6),-(SP)
            movea.l ($3C,A6),A0
            jsr     (A0)
            addq.w  #8,SP
            movea.l (SP)+,A1
            move.l  D0,(8,A1)
            move.l  ($20,A6),(4,A1)
            move.l  (SP)+,D0
            rts
sub_408FF152:
            move.l  A2,-(SP)
            movea.l AnRTS.L7,A2
            bsr.w   sub_408FEB08
            sub.l   D0,D0
            move.l  D0,($10,A2)
            move.l  D0,($94,A2)
            movea.l (SP)+,A2
            rts
.L1:
            movea.l AnRTS.L32,A0
            move.l  D0,-(SP)
            jsr     (A0)
            moveq   #-1,D0
            unlk    A6
            rts
SONICXMIT:
            link.w  A6,#-4
            movea.l AnRTS.L31,A0
            jsr     (A0)
            move.l  AnRTS.L12,D1
            beq.b   sub_408FF152.L1
            move.l  A2,(-4,A6)
            move.l  D0,-(SP)
            lea     AnRTS.L12,A0
            movea.l (A0),A1
            move.l  (A1),(A0)
            exg     A1,A2
            movea.l AnRTS.L32,A0
            jsr     (A0)
            exg     A1,A2
            movea.l (8,A6),A2
            sub.l   D0,D0
            move.l  D0,($C,A1)
            move.l  D0,(8,A1)
            move.l  D0,(A1)
            move.l  D0,(4,A1)
            lea     ($10,A1),A0
fragloop:
            sub.l   D0,D0
            move.w  (A2)+,D0
            beq.b   .L1
            addq.l  #1,($C,A1)
            add.l   D0,(8,A1)
            move.l  D0,-(SP)
            move.l  (A2)+,D0
            move.l  D0,(A0)+
            swap    D0
            move.l  D0,(A0)+
            move.l  (SP)+,D0
            move.l  D0,(A0)+
            bra.b   fragloop
.L1:
            move.l  (8,A1),D0
            ext.l   D0
            subi.l  #$3C,D0
            bcc.b   .L2
            neg.l   D0
            addq.l  #1,($C,A1)
            add.l   D0,(8,A1)
            move.l  AnRTS.L16,D1
            sub.l   AnRTS.L17,D1
            add.l   AnRTS.L18,D1
            move.l  D1,(A0)+
            swap    D1
            move.l  D1,(A0)+
            move.l  D0,(A0)+
.L2:
            moveq   #1,D0
            move.l  D0,(A0)
            exg     A1,A2
            movea.l AnRTS.L31,A0
            jsr     (A0)
            exg     A1,A2
            movea.l AnRTS.L7,A2
            move.l  AnRTS.L11,D0
            bne.b   .L3
            lea     AnRTS.L11,A0
            move.l  A1,(A0)
            bra.b   .L6
.L3:
            movea.l D0,A0
            move.l  ($18,A2),D1
            swap    D1
.L4:
            move.l  ($C,A0),D0
            add.w   D0,D0
            move.w  D0,-(SP)
            add.w   D0,D0
            add.w   (SP)+,D0
            add.w   D0,D0
            lea     ($10,A0),A0
            lea     (0,A0,D0.w),A0
            move.l  (A0),D0
            btst    #0,D0
            bne.b   .L5
            move.w  D0,D1
            sub.l   AnRTS.L10,D1
            add.l   AnRTS.L9,D1
            movea.l D1,A0
            bra.b   .L4
.L5:
            move.l  A1,D0
            sub.l   AnRTS.L9,D0
            add.l   AnRTS.L10,D0
            move.l  D0,(A0)
.L6:
            lea     AnRTS.L8,A0
            tst.l   (A0)
            bne.b   .L7
            lea     AnRTS.L11,A1
            move.l  (A1),(A0)
            moveq   #0,D0
            move.l  D0,(A1)
            move.l  (A0),D0
            sub.l   AnRTS.L9,D0
            add.l   AnRTS.L10,D0
            move.l  D0,($1C,A2)
            moveq   #2,D0
            move.l  D0,(A2)
.L7:
            movea.l AnRTS.L32,A0
            jsr     (A0)
            addq.w  #4,SP
            movea.l (-4,A6),A2
            unlk    A6
            sub.l   D0,D0
            rts
sub_408FF298:
            link.w  A6,#0
            movem.l D3-D4/A2,-(SP)
            movea.l AnRTS.L7,A2
            move.l  (8,A6),D1
            move.w  ($C,A6),D2
            tst.l   ($E,A6)
            beq.b   .L4
.L1:
            move.l  (A2),D0
            eori.w  #$28,D0
            bne.b   .L1
            move.l  ($94,A2),D0
            moveq   #$F,D3
.L2:
            asl.w   #1,D0
            dbcc    D3,.L2
            bcc.b   .L3
            move.w  D3,D0
            ext.l   D0
            bra.w   .L9
.L3:
            movea.l AnRTS.L13,A0
            ror.w   #8,D2
            move.l  D2,($C,A0)
            ror.w   #8,D1
            move.l  D1,(8,A0)
            swap    D1
            ror.w   #8,D1
            move.l  D1,(4,A0)
            move.l  ($94,A2),D0
            bset    D3,D0
            move.l  D0,($10,A0)
            bsr.b   sub_408FF368
            move.l  D3,D0
            bra.b   .L9
.L4:
            bsr.w   sub_408FEB08
            moveq   #$F,D3
            move.l  ($94,A2),D0
.L5:
            asl.w   #1,D0
            dbcs    D3,.L5
            bcs.b   .L8
.L6:
            bsr.w   sub_408FEAD4
            move.w  D3,D0
            ext.l   D0
            bra.b   .L9
.L7:
            subq.w  #1,D3
            bmi.b   .L6
            bra.b   .L5
.L8:
            move.l  D3,($84,A2)
            move.l  ($8C,A2),D4
            ror.w   #8,D4
            move.w  D4,-(SP)
            move.l  ($90,A2),D4
            ror.w   #8,D4
            move.w  D4,-(SP)
            cmp.l   (SP)+,D1
            bne.b   .L7
            move.l  ($88,A2),D4
            ror.w   #8,D4
            cmp.w   D4,D2
            bne.b   .L7
            movea.l AnRTS.L13,A0
            sub.l   D2,D2
            move.l  D2,($C,A0)
            move.l  D2,(8,A0)
            move.l  D2,(4,A0)
            move.l  ($94,A2),D0
            bclr    D3,D0
            move.l  D0,($10,A0)
            bsr.w   sub_408FEAD4
            bsr.b   sub_408FF368
            sub.l   D0,D0
.L9:
            movem.l (SP)+,D3-D4/A2
            unlk    A6
            rts
sub_408FF368:
            move.l  D3,(A0)
            move.l  A0,D0
            sub.l   AnRTS.L14,D0
            add.l   AnRTS.L15,D0
            move.l  D0,($98,A2)
            moveq   #1,D0
            move.l  D0,($9C,A2)
            moveq   #9,D0
            bra.w   sub_408FEB24
sub_408FF384:
            movem.l A3-A4,-(SP)
            movea.l ($10,SP),A4
            movea.l ($C,SP),A3
            move.w  #$FB,($1A,A3)
            move.l  A4,($1E,A3)
            subq.l  #2,SP
            move.l  A3,-(SP)
            moveq   #0,D0
            move.b  D0,-(SP)
            jsr     sub_408FF5AE
            move.w  #$F8,($1A,A3)
            subq.l  #2,SP
            move.l  A3,-(SP)
            moveq   #0,D0
            move.b  D0,-(SP)
            jsr     sub_408FF5AE
            addq.l  #4,SP
            movem.l (SP)+,A3-A4
            rts
sub_408FF3C0:
            link.w  A6,#-$108
            movem.l A3-A4,-(SP)
            movea.l ($C,A6),A4
            lea     (-$38,A6),A3
            lea     .L9,A0
            lea     (-$24,A6),A1
            moveq   #7,D0
.L1:
            move.l  (A0)+,(A1)+
            dbra    D0,.L1
            move.w  (A0)+,(A1)+
            move.b  (A0),(A1)
            move.w  ($A,A6),(-$84,A6)
            moveq   #0,D0
            move.l  D0,(-$90,A6)
            move.w  #$F7,(-$82,A6)
            move.w  #$809B,(-$80,A6)
            move.l  D0,(-$7E,A6)
            subq.l  #2,SP
            pea     (-$9C,A6)
            moveq   #0,D1
            move.b  D1,-(SP)
            jsr     sub_408FF5AE
            tst.w   (SP)+
            beq.b   .L2
            moveq   #0,D0
            bra.w   .L8
.L2:
            move.w  #$FA,(-$82,A6)
            lea     (-$108,A6),A0
            move.l  A0,(-$7E,A6)
            move.w  #$36,(-$7A,A6)
            subq.l  #2,SP
            pea     (-$9C,A6)
            moveq   #1,D0
            move.b  D0,-(SP)
            jsr     sub_408FF5AE
            tst.w   (SP)+
            beq.b   .L3
            move.w  #$F8,(-$82,A6)
            subq.l  #2,SP
            pea     (-$9C,A6)
            moveq   #0,D0
            move.b  D0,-(SP)
            jsr     sub_408FF5AE
            moveq   #0,D0
            addq.l  #2,SP
            bra.w   .L8
.L3:
            lea     (-$6A,A6),A0
            lea     (-$9C,A6),A1
            moveq   #$B,D0
.L4:
            move.l  (A1)+,(A0)+
            dbra    D0,.L4
            move.w  (A1)+,(A0)+
            move.w  #$36,(A3)
            lea     (-$D2,A6),A0
            move.l  A0,(2,A3)
            clr.w   (6,A3)
            lea     (-$D2,A6),A0
            movea.l A4,A1
            move.l  (A1)+,(A0)+
            move.w  (A1)+,(A0)+
            lea     (-$CC,A6),A0
            movea.l A4,A1
            move.l  (A1)+,(A0)+
            move.w  (A1)+,(A0)+
            move.w  #$809B,(-$C6,A6)
            pea     (-$24,A6)
            pea     (-$C4,A6)
            moveq   #$23,D0
            move.l  D0,-(SP)
            jsr     sub_408FF594
            move.l  A3,(-$4C,A6)
            move.w  #$F9,(-$50,A6)
            subq.l  #2,SP
            pea     (-$6A,A6)
            moveq   #0,D0
            move.b  D0,-(SP)
            jsr     sub_408FF5AE
            tst.w   (SP)+
            beq.b   .L5
            pea     (-$9C,A6)
            pea     (-$6A,A6)
            jsr     sub_408FF384
            moveq   #0,D0
            addq.l  #8,SP
            bra.b   .L8
.L5:
            pea     (-$2C,A6)
            jsr     sub_408FF5A4
            bra.b   .L7
.L6:
            pea     (-$28,A6)
            jsr     sub_408FF5A4
            move.l  (-$28,A6),D0
            sub.l   (-$2C,A6),D0
            moveq   #3,D1
            cmp.l   D0,D1
            bcc.b   .L7
            pea     (-$9C,A6)
            pea     (-$6A,A6)
            jsr     sub_408FF384
            moveq   #0,D0
            addq.l  #8,SP
            bra.b   .L8
.L7:
            moveq   #1,D0
            cmp.w   (-$8C,A6),D0
            beq.b   .L6
            move.w  #$F8,(-$50,A6)
            subq.l  #2,SP
            pea     (-$6A,A6)
            moveq   #0,D0
            move.b  D0,-(SP)
            jsr     sub_408FF5AE
            move.l  D0,-(SP)
            moveq   #0,D1
            move.l  D1,-(SP)
            moveq   #1,D2
            move.l  D2,-(SP)
            pea     (-$C4,A6)
            pea     (-$FA,A6)
            jsr     sub_408FF5C0
            lea     ($10,SP),SP
            move.l  D0,D1
            move.l  (SP)+,D0
            moveq   #0,D2
            tst.b   D1
            seq     D2
            neg.b   D2
            seq     D0
            neg.b   D0
            addq.l  #2,SP
.L8:
            movem.l (-$110,A6),A3-A4
            unlk    A6
            rts
.L9:
            dc.b    '(c) 1990-1991 Apple Computer, Inc.'
            dc.w    0,$225F,$201F,$A04C,$2E80,$4E71,$7000
.L10:
            move.l  A1,-(SP)
.L11:
            move.w  D0,MemErr
            rts
            moveq   #0,D0
            bra.b   .L11
sub_408FF594:
            move.l  (SP)+,D1
            move.l  (SP)+,D0
            movea.l (SP)+,A1
            movea.l (SP)+,A0
            _BlockMove
            movea.l D1,A1
            jmp     sub_408FF3C0.L10
sub_408FF5A4:
            movea.l (SP)+,A1
            movea.l (SP)+,A0
            move.l  TimeLM,(A0)
            jmp     (A1)
sub_408FF5AE:
            movea.l (SP)+,A1
            move.b  (SP)+,D0
            movea.l (SP)+,A0
            bne.b   .L1
            _Control
            bra.b   .L2
.L1:
            _Control async
.L2:
            move.w  D0,(SP)
            jmp     (A1)
sub_408FF5C0:
            link.w  A6,#0
            moveq   #1,D0
            movea.l (8,A6),A0
            cmpa.l  ($C,A6),A0
            beq.b   .L5
            move.l  A0,-(SP)
            jsr     sub_408FF636
            addq.w  #4,SP
            move.l  ($C,A6),-(SP)
            jsr     sub_408FF636
            addq.w  #4,SP
            movea.l (8,A6),A0
            movea.l ($C,A6),A1
            moveq   #0,D0
            move.b  (A0)+,D0
            swap    D0
            move.b  (A1)+,D0
            tst.l   ($14,A6)
            beq.b   .L2
            tst.l   ($10,A6)
            beq.b   .L1
            _CmpString case
            bra.b   .L4
.L1:
            _CmpString
            bra.b   .L4
.L2:
            tst.l   ($10,A6)
            beq.b   .L3
            _CmpString case,marks
            bra.b   .L4
.L3:
            _CmpString marks
.L4:
            move.w  D0,-(SP)
            move.l  (8,A6),-(SP)
            jsr     sub_408FF668
            addq.w  #4,SP
            move.l  ($C,A6),-(SP)
            jsr     sub_408FF668
            addq.w  #4,SP
            move.w  (SP)+,D0
            eori.b  #1,D0
            ext.w   D0
            ext.l   D0
.L5:
            unlk    A6
            rts
sub_408FF636:
            move.l  (4,SP),D0
            beq.b   .L4
            movea.l D0,A0
            movea.l A0,A1
            move.b  (A1)+,D0
            beq.b   .L3
.L1:
            move.b  (A1),D1
            move.b  D0,(A1)+
            move.b  D1,D0
            bne.b   .L1
            suba.l  A0,A1
            move.l  A1,D0
            subq.w  #1,D0
            cmpi.l  #$FF,D0
            ble.b   .L2
            move.l  #$FF,D0
.L2:
            move.b  D0,(A0)
.L3:
            move.l  (4,SP),D0
.L4:
            rts
sub_408FF668:
            move.l  (4,SP),D0
            beq.b   .L3
            movea.l D0,A0
            moveq   #0,D0
            move.b  (A0),D0
            bra.b   .L2
.L1:
            move.b  (1,A0),(A0)+
.L2:
            dbra    D0,.L1
            clr.b   (A0)
.L3:
            move.l  (4,SP),D0
            rts
