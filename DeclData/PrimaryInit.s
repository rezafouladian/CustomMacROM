sPrimaryInitRec:
            dc.l    sRBVDrvrDir-sPrimaryInitRec
            dc.b    2                               ; revision level
            dc.b    sCPU68020
            dc.w    0
            dc.l    PrimaryInit-*                   ; offset to the code
PrimaryInit:
            link.w  A6,#-$4B
            move.w  #1,(2,A0)
            clr.b   (-7,A6)
            clr.b   (-5,A6)
            move.w  #$80,(-$42,A6)
            lea     Blast.L3,A1
            clr.w   D0
            move.b  BoxFlag,D1
            addq.w  #1,D1
            lea     (-$38,A6),A0
            lea     (-$40,A6),A2
            move.l  A2,(A0)
            _sReadPRAMrec
            tst.w   (A2)
            bne.b   .L19
            move.b  D1,($32,A0)
            _sRsrcInfo
            move.b  #$20,($32,A0)
            _sReadWord
            move.w  (2,A0),(A2)
            move.l  A2,(4,A0)
            _sInitSlotPRAM
.L19:
            move.w  (A1)+,D2
.L20:
            move.b  (A1)+,D0
            cmp.b   D0,D1
            beq.b   .L21
            move.b  D0,($32,A0)
            _sDeleteSRTRec
.L21:
            dbra    D2,.L20
            move.b  BoxFlag,D1
            lea     Blast.L4,A1
            move.w  (A1)+,D2
.L22:
            move.b  (A1)+,D0
            cmp.b   D0,D1
            beq.b   .L24
            dbra    D2,.L22
            lea     Blast.L5,A1
            move.w  (A1)+,D2
.L23:
            move.b  (A1)+,D0
            cmp.b   D0,D1
            beq.b   .L25
            dbra    D2,.L23
            bra.b   .L26
.L24:
            move.b  #$F1,($32,A0)
            _sDeleteSRTRec
            bra.b   .L27
.L25:
            move.b  #$F0,($32,A0)
            _sDeleteSRTRec
            bra.b   .L27
.L26:
            move.b  #$F0,($32,A0)
            _sDeleteSRTRec
            move.b  #$F1,($32,A0)
            _sDeleteSRTRec
.L27:
            move.b  #$FE,($32,A0)
            _sDeleteSRTRec
            btst    #7,($DD1).w                     ; TestFor SonicExists
            bne.b   .L28
            move.b  #$FD,($32,A0)
            _sDeleteSRTRec
            bra.b   .L30
.L28:
            move.l  A2,-(SP)
            movea.l UnivInfoPtr,A2
            adda.l  (A2),A2
            movea.l ($5C,A2),A2
            moveq   #4,D0
            move.l  D0,(A2)
.L29:
            move.l  (A2),D0
            btst    #3,D0
            bne.b   .L29
            move.l  #$80,D0
            move.l  D0,(A2)
            sub.l   D0,D0
            move.l  D0,($10,A2)
            move.l  D0,($94,A2)
            movea.l (SP)+,A2
.L30:
            btst    #3,AddrMapFlags                 ; TestFor MSCExists
            bne.w   DEIDSequence.L9
            btst    #5,($DD2).w                     ; TestFor RBVExists
            bne.w   .L33
            btst    #7,($DD7).w                     ; TestFor V8ChipBit
            bne.w   V8Init
            btst    #6,($DD1).w                     ; TestFor JAWSExists
            bne.w   DEIDSequence.L4
            btst    #2,AddrMapFlags                 ; TestFor DAFBExists
            bne.w   DEIDSequence.L12
            lea     (-$38,A6),A0
            lea     ModeList,A1
            move.w  (A1)+,D1
.L31:
            move.b  (A1)+,($32,A0)
            _sDeleteSRTRec
            dbra    D1,.L31
.L32:
            unlk    A6
            rts
.L33:
            movea.l VIA2,A3
            move.b  #$40,($12,A3)
            moveq   #1,D0
            _SwapMMUMode
            movea.l BootGlobPtr,A0
            move.l  (A0),D1
            _SwapMMUMode
            tst.l   D1
            bne.w   .L55
            sf      (-$43,A6)
            cmpi.b  #8,BoxFlag
            beq.b   .L34
            cmpi.b  #$A,BoxFlag
            bne.b   .L35
.L34:
            st      (-$43,A6)
.L35:
            lea     (-$38,A6),A0
            lea     (-$40,A6),A1
            move.l  A1,(A0)
            _sReadPRAMrec
            move.b  (3,A1),D5
            move.b  (4,A1),D6
            move.b  ($10,A3),D4
            lsr.b   #3,D4
            andi.b  #7,D4
            cmpi.b  #0,D4
            beq.b   .L36
            cmpi.b  #3,D4
            beq.b   .L36
            cmpi.b  #4,D4
            beq.b   .L36
            cmpi.b  #7,D4
            bne.b   .L37
            cmpi.b  #9,BoxFlag
            beq.b   .L37
            cmpi.b  #$A,BoxFlag
            beq.b   .L37
.L36:
            clr.b   D4
            clr.b   D6
            tst.b   D5
            beq.b   .L43
            bra.b   .L42
.L37:
            moveq   #0,D0
            cmpi.l  #$100000,MemTop
            bhi.b   .L38
            bset    #3,D0
.L38:
            tst.b   (-$43,A6)
            beq.b   .L39
            bset    #4,D0
.L39:
            exg     D0,D6
            eor.b   D6,D0
            bne.b   .L40
            move.b  D5,D0
            andi.b  #7,D0
            cmp.b   D0,D4
            bne.b   .L40
            move.b  D5,D4
            bra.b   .L43
.L40:
            bset    #7,D4
            or.b    D6,D4
            cmpi.l  #$100000,MemTop
            bhi.b   .L41
            bclr    #4,D4
.L41:
            clr.b   VidType
            lea     (-$42,A6),A0
            _SetVideoDefault
            lea     (-$38,A6),A0
.L42:
            move.b  D4,(-$3D,A6)
            move.b  D6,(-$3C,A6)
            move.b  #$80,(-$3E,A6)
            move.l  (A0),(4,A0)
            _sPutPRAMRec
.L43:
            tst.b   D4
            bne.b   .L44
            move.b  #$40,($10,A3)
            bra.b   .L45
.L44:
            clr.b   ($10,A3)
.L45:
            lea     (-$38,A6),A0
            lea     ModeList,A1
            bset    #7,D4
            move.b  D4,D3
            andi.b  #$67,D3
            move.w  (A1)+,D1
.L46:
            move.b  (A1)+,D2
            move.b  D2,($32,A0)
            cmp.b   D4,D2
            beq.b   .L49
            tst.b   (-$43,A6)
            beq.b   .L47
            cmpi.w  #$86,D2
            beq.b   .L48
            cmpi.w  #$81,D2
            beq.b   .L48
.L47:
            move.b  D2,D5
            andi.b  #$67,D5
            cmp.b   D5,D3
            bne.b   .L48
            move.l  #1,($18,A0)
            clr.l   (4,A0)
            _sSetsRsrcState
            bra.b   .L49
.L48:
            _sDeleteSRTRec
.L49:
            dbra    D1,.L46
            cmpi.b  #$80,D4
            beq.w   .L32
            andi.b  #7,D4
            cmpi.b  #6,D4
            bne.b   .L50
            lea     Blast.L8,A1
            bra.b   .L53
.L50:
            cmpi.b  #2,D4
            bne.b   .L51
            lea     Blast.L7,A1
            bra.b   .L53
.L51:
            cmpi.b  #7,D4
            bne.b   .L52
            lea     Blast.L9,A1
            bra.b   .L53
.L52:
            lea     Blast.L6,A1
.L53:
            jsr     Blast
            btst    #6,($DD2).w                     ; TestFor VDACExists
            beq.w   .L32
            movea.l UnivInfoPtr,A0
            adda.l  (A0),A0
            movea.l ($38,A0),A3
            move.b  #$FF,(8,A3)
            lea     (4,A3),A0
            move.b  #$FE,(-4,A0)
            cmpi.b  #1,D4
            bne.b   .RGB
            sf      (A0)
            sf      (A0)
            st      (A0)
            bra.w   .L32
.RGB:
            st      (A0)
            st      (A0)
            st      (A0)
            sf      (A0)
            sf      (A0)
            sf      (A0)
            bra.w   .L32
.L55:
            move.b  #$40,($10,A3)
; V8Init
V8Init:
            movea.l VIA2,A3
            move.b  #$40,($12,A3)
            lea     (-$38,A6),A0
            lea     (-$40,A6),A1
            move.l  A1,(A0)
            _sReadPRAMrec
            move.b  (3,A1),D5
            move.b  (4,A1),D6
            move.b  ($10,A3),D3
            lsr.b   #3,D3
            andi.b  #7,D3
            movea.l #$50F40000,A2                   ; V8vRAMBase
            move.b  D3,D4
            move.l  #'512K',($7FFFC.l,A2)
            move.l  #'256K',($3FFFC.l,A2)
            cmpi.l  #'512K',($7FFFC.l,A2)
            beq.b   .EndSize
            cmpi.l  #'256K',($3FFFC.l,A2)
            bne.b   .L57
            bset    #3,D4
            bra.b   .EndSize
.L57:
            cmpi.b  #6,D3
            bne.w   .NoMon
            move.b  #$16,D4
.EndSize:
            sf      D7
            lea     (-$38,A6),A0
            move.b  #3,($30,A0)
            move.w  #$A,($28,A0)
            move.w  #$15,($2A,A0)
            _sNextTypesRsrc
            beq.b   .GetFlags
            clr.b   ($30,A0)
            move.w  #1,($28,A0)
            clr.w   ($2A,A0)
            clr.w   ($2C,A0)
            clr.w   ($2E,A0)
            move.b  #$E,($31,A0)
            moveq   #0,D0
            bset    #1,D0
            move.l  D0,($18,A0)
            _sGetsRsrc
            beq.b   .EndID
            bsr.w   DEIDSequence
            bne.b   .EndID
            move.b  #$FE,($32,A0)
            clr.b   ($31,A0)
            clr.l   (4,A0)
            clr.w   ($26,A0)
            clr.l   ($18,A0)
            _sInsertSRTRec
            bra.b   .hasDE
.GetFlags:
            move.b  #$80,($32,A0)
            _sReadWord
            bne.b   .EndID
            move.w  (2,A0),D0
            btst    #0,D0
            beq.b   .EndID
.hasDE:
            cmpi.b  #2,D3
            bne.b   .EndID
            st      D7
.EndID:
            clr.l   ($18,A0)
            clr.b   ($31,A0)
            cmpi.b  #7,D3
            bne.w   .ChkMon
            move.l  A0,-(SP)
            subq.w  #4,SP
            movea.l SP,A0
            move.l  #$400FC,D0
            _ReadXPRam
            move.l  (SP)+,D0
            movea.l (SP)+,A0
            cmpi.l  #'RNIN',D0
            bne.b   .NoMon
            move.b  #2,D3
            andi.b  #$F8,D4
            or.b    D3,D4
            move.b  D4,D6
            move.b  D4,D5
            ori.b   #$A0,D5
            sf      D7
            bra.b   IsSame
.NoMon:
            clr.b   D4
            clr.b   D6
            bra.w   .WrPRAM
.ChkMon:
            move.b  D5,D0
            andi.b  #7,D0
            cmpi.b  #2,D0
            bne.b   .L64
            btst    #4,D5
            beq.b   .L64
            tst.b   D7
            beq.b   .L65
.L64:
            cmp.b   D6,D4
            beq.b   IsSame
.L65:
            move.b  D4,D6
.WrPRAM:
            move.b  D6,(4,A1)
            move.b  D4,D5
            ori.b   #$A0,D5
            move.b  D5,(3,A1)
            move.b  #$80,(2,A1)
            move.l  A1,(4,A0)
            _sPutPRAMRec
            clr.b   VidType
IsSame:
            move.b  (1,A3),D0
            move.b  D5,D2
            andi.b  #$17,D2
            cmpi.b  #$12,D2
            bne.b   .L68
            bset    #0,D0
.L68:
            move.b  D0,(1,A3)
            cmpi.b  #$12,D2
            bne.b   .L69
            move.b  #1,($10,A3)
            bra.b   .L70
.L69:
            clr.b   ($10,A3)
.L70:
            cmpi.b  #$B6,D5
            bne.b   PruneElsie
            move.w  #$34,D0
            _NewPtrSysClear
            move.w  #$34,D0
            movea.l UnivInfoPtr,A1
            move.l  A1,D1
            sub.l   A0,D1
            exg     A0,A1
            _BlockMove
            move.l  A1,UnivInfoPtr
            add.l   D1,(A1)
            add.l   D1,(4,A1)
            add.l   D1,(8,A1)
            add.l   D1,($C,A1)
            add.l   D1,($28,A1)
            add.l   D1,($2C,A1)
            addi.l  #$10,(8,A1)
            lea     (-$38,A6),A0
PruneElsie:
            lea     ModeList,A1
            move.b  D5,D4
            andi.b  #$6F,D4
            move.w  (A1)+,D1
.L72:
            move.b  (A1)+,D2
            move.b  D2,($32,A0)
            cmp.b   D5,D2
            beq.b   .L74
            move.b  D2,D6
            andi.b  #$6F,D6
            cmp.b   D6,D4
            bne.b   .L73
            tst.b   D7
            beq.b   .L73
            move.l  #1,($18,A0)
            clr.l   (4,A0)
            _sSetsRsrcState
            bra.b   .L74
.L73:
            _sDeleteSRTRec
.L74:
            dbra    D1,.L72
            cmpi.b  #$A0,D5
            beq.w   PrimaryInit.L32
            move.b  D5,D0
            andi.b  #$1F,D0
            cmpi.b  #3,D3
            bne.b   .L75
            lea     Blast.L12,A1
            bra.b   .L78
.L75:
            cmpi.b  #$16,D0
            bne.b   .L76
            lea     Blast.L8,A1
            bra.b   .L78
.L76:
            cmpi.b  #6,D3
            bne.b   .L77
            lea     Blast.L13,A1
            bra.b   .L78
.L77:
            lea     Blast.L14,A1
.L78:
            btst    #3,D5
            beq.b   .L79
            lea     ($12,A1),A1
.L79:
            jsr     Blast
            movea.l UnivInfoPtr,A0
            adda.l  (A0),A0
            movea.l ($38,A0),A3
            move.b  #8,(2,A3)
            addq.w  #1,A3
            move.b  #$7F,(-1,A3)
            st      (A3)
            st      (A3)
            st      (A3)
            move.b  #$FF,(-1,A3)
            sf      (A3)
            sf      (A3)
            sf      (A3)
            bra.w   PrimaryInit.L32
DEIDSequence:
            movem.l D0-D2/A2-A5,-(SP)
            moveq   #1,D0
            _SwapMMUMode
            move.w  D0,-(SP)
            move    SR,-(SP)
            ori     #$700,SR
            movea.l BusErrVct,A4
            lea     .L1,A2
            lea     .L2,A5
            move.l  A5,BusErrVct
            movea.l #$FE000000,A3
            moveq   #0,D1
            moveq   #0,D2
            move.w  ($1C,A3),D1
            move.w  ($10,A3),D0
            addq.w  #1,D1
            cmp.w   ($1C,A3),D1
            bne.b   .L1
            move.w  ($10,A3),D0
            move.w  ($10,A3),D0
            move.w  ($10,A3),D0
            move.w  ($1C,A3),D2
.L1:
            move    (SP)+,SR
            move.l  A4,BusErrVct
            move.w  (SP)+,D0
            _SwapMMUMode
            addq.w  #3,D1
            cmp.w   D1,D2
            movem.l (SP)+,D0-D2/A2-A5
            rts
.L2:
            move.l  D0,-(SP)
            move.w  ($E,SP),D0
            andi.w  #$F1C0,D0
            cmpi.w  #$140,D0
            bne.b   .L3
            move.b  ($A,SP),D0
            lsr.b   #4,D0
            cmpi.b  #$B,D0
            bne.b   .L3
            move.b  ($14,SP),D0
            cmpi.b  #$FF,D0
            beq.b   .L3
            cmpi.b  #$F0,D0
            beq.b   .L3
            move.l  (SP),D0
            move.l  A2,($5A,SP)
            move.w  (4,SP),($58,SP)
            clr.w   ($5E,SP)
            lea     ($58,SP),SP
            rte
.L3:
            move.l  (SP)+,D0
            jmp     (A4)
.L4:
            lea     (-$38,A6),A0
            lea     ModeList,A1
            move.w  (A1)+,D1
.L5:
            move.b  (A1)+,D2
            cmpi.b  #$E0,D2
            beq.b   .L6
            move.b  D2,($32,A0)
            _sDeleteSRTRec
.L6:
            dbra    D1,.L5
            lea     Blast.L10,A1
            jsr     Blast
            bra.w   PrimaryInit.L32
            movea.l VIA2,A0
            move.b  #$40,($12,A0)
            lea     (-$38,A6),A0
            lea     ModeList,A1
            move.w  (A1)+,D1
.L7:
            move.b  (A1)+,D2
            cmpi.b  #$E1,D2
            beq.b   .L8
            move.b  D2,($32,A0)
            _sDeleteSRTRec
.L8:
            dbra    D1,.L7
            lea     Blast.L11,A1
            jsr     Blast
            bra.w   PrimaryInit.L32
.L9:
            lea     (-$38,A6),A0
            lea     ModeList,A1
            move.w  (A1)+,D1
.L10:
            move.b  (A1)+,D2
            cmpi.b  #$E2,D2
            beq.b   .L11
            move.b  D2,($32,A0)
            _sDeleteSRTRec
.L11:
            dbra    D1,.L10
            lea     Blast.L10,A1
            jsr     Blast
            bra.w   PrimaryInit.L32
.L12:
            moveq   #1,D0
            _SwapMMUMode
            move.b  D0,(-$44,A6)
            movea.l VIA2,A0
            btst    #5,(A0)
            seq     (-$43,A6)
            movea.l UnivInfoPtr,A4
            movea.l A4,A3
            adda.l  (A3),A3
            movea.l ($68,A3),A3
            clr.l   ($200,A3)
            nop
            move.l  #6,($220,A3)
            nop
            move.l  #1,($200,A3)
            nop
            clr.l   ($220,A3)
            nop
            clr.l   ($200,A3)
            nop
            move.l  ($220,A3),D0
            andi.l  #$F,D0
            cmpi.b  #6,D0
            seq     (-$4B,A6)
            lea     ModeList.L18,A1
            moveq   #0,D0
            movea.l A3,A2
            move.l  A0,-(SP)
            movea.l A3,A0
            tst.b   (-$43,A6)
            bne.b   .L13
            ori.l   #$800,($10,A0)
.L13:
            movea.l (SP)+,A0
            lea     ($300,A2),A2
            move.w  #$F,D1
.L14:
            move.b  (A1)+,D0
            move.l  D0,(A2)
            lea     ($10,A2),A2
            dbra    D1,.L14
            addq.l  #4,A1
            movea.l A3,A2
            move.w  #4,D1
.L15:
            move.w  (A1)+,D0
            move.l  D0,(A2)+
            dbra    D1,.L15
            move.l  A0,-(SP)
            movea.l A3,A0
            tst.b   (-$43,A6)
            bne.b   .L16
            ori.l   #$800,($10,A0)
.L16:
            movea.l (SP)+,A0
            movea.l A3,A2
            lea     ($100,A2),A2
            move.w  (A1)+,D0
            move.l  D0,(A2)
            lea     ($24,A2),A2
            move.w  #$11,D1
.L17:
            move.w  (A1)+,D0
            move.l  D0,(A2)+
            dbra    D1,.L17
            movea.l A3,A2
            clr.l   ($200,A3)
            lea     ($220,A2),A2
            move.w  (A1)+,D0
            move.l  D0,(A2)
            nop
            tst.l   ($200,A3)
            move.l  A0,-(SP)
            movea.l A3,A0
            adda.w  #$20,A0
            move.l  #3,(A0)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L18:
            tst.l   (A0)
            dbra    D0,.L18
            movem.l (SP)+,D0/A0
            move.l  #7,(A0)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L19:
            tst.l   (A0)
            dbra    D0,.L19
            movem.l (SP)+,D0/A0
            move.l  #3,(A0)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L20:
            tst.l   (A0)
            dbra    D0,.L20
            movem.l (SP)+,D0/A0
            move.l  #2,(A0)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L21:
            tst.l   (A0)
            dbra    D0,.L21
            movem.l (SP)+,D0/A0
            clr.l   (A0)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L22:
            tst.l   (A0)
            dbra    D0,.L22
            movem.l (SP)+,D0/A0
            movea.l (SP)+,A0
            move.l  A0,-(SP)
            movea.l A3,A0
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
            clr.l   ($104,A3)
            movea.l A4,A0
            adda.l  (8,A4),A0
            movea.l (4,A0),A0
            move.l  #'2MEG',($1FEFFC.l,A0)
            nop
            move.l  #'1meg',($FEFFC.l,A0)
            nop
            move.l  #$312E354D,($17EFFC.l,A0)
            nop
            move.l  #$3531324B,($7EFFC.l,A0)
            nop
            moveq   #2,D2
            cmpi.l  #'1meg',($FEFFC.l,A0)
            bne.b   .L23
            subq.w  #1,D2
            cmpi.l  #$312E354D,($17EFFC.l,A0)
            bne.b   .L23
            cmpi.l  #'2MEG',($1FEFFC.l,A0)
            bne.b   .L23
            subq.w  #1,D2
.L23:
            clr.w   D4
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L24:
            tst.l   (A0)
            dbra    D0,.L24
            movem.l (SP)+,D0/A0
            move.l  A0,-(SP)
            clr.l   -(SP)
            movea.l A3,A0
            move.l  ($1C,A0),(SP)
            not.b   (3,SP)
            andi.b  #7,(3,SP)
            move.b  (3,SP),D4
            move.l  A0,-(SP)
            movea.l A0,A0
            move.l  #7,($1C,A0)
            movem.l D0/A0,-(SP)
            movea.l A0,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L25:
            tst.l   (A0)
            dbra    D0,.L25
            movem.l (SP)+,D0/A0
            movea.l (SP)+,A0
            tst.l   (SP)+
            movea.l (SP)+,A0
            move.b  D4,(-$49,A6)
            cmpi.b  #7,D4
            bne.w   .L39
            clr.b   D4
            clr.b   D0
            move.l  #3,($1C,A3)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L26:
            tst.l   (A0)
            dbra    D0,.L26
            movem.l (SP)+,D0/A0
            move.l  A0,-(SP)
            clr.l   -(SP)
            movea.l A3,A0
            move.l  ($1C,A0),(SP)
            not.b   (3,SP)
            andi.b  #7,(3,SP)
            move.b  (3,SP),D0
            move.l  A0,-(SP)
            movea.l A0,A0
            move.l  #7,($1C,A0)
            movem.l D0/A0,-(SP)
            movea.l A0,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L27:
            tst.l   (A0)
            dbra    D0,.L27
            movem.l (SP)+,D0/A0
            movea.l (SP)+,A0
            tst.l   (SP)+
            movea.l (SP)+,A0
            andi.b  #3,D0
            move.b  D0,D4
            lsl.b   #2,D4
            move.l  #5,($1C,A3)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L28:
            tst.l   (A0)
            dbra    D0,.L28
            movem.l (SP)+,D0/A0
            move.l  A0,-(SP)
            clr.l   -(SP)
            movea.l A3,A0
            move.l  ($1C,A0),(SP)
            not.b   (3,SP)
            andi.b  #7,(3,SP)
            move.b  (3,SP),D0
            move.l  A0,-(SP)
            movea.l A0,A0
            move.l  #7,($1C,A0)
            movem.l D0/A0,-(SP)
            movea.l A0,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L29:
            tst.l   (A0)
            dbra    D0,.L29
            movem.l (SP)+,D0/A0
            movea.l (SP)+,A0
            tst.l   (SP)+
            movea.l (SP)+,A0
            andi.b  #5,D0
            bclr    #2,D0
            beq.b   .L30
            bset    #1,D0
.L30:
            or.b    D0,D4
            lsl.b   #2,D4
            move.l  #6,($1C,A3)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L31:
            tst.l   (A0)
            dbra    D0,.L31
            movem.l (SP)+,D0/A0
            move.l  A0,-(SP)
            clr.l   -(SP)
            movea.l A3,A0
            move.l  ($1C,A0),(SP)
            not.b   (3,SP)
            andi.b  #7,(3,SP)
            move.b  (3,SP),D0
            move.l  A0,-(SP)
            movea.l A0,A0
            move.l  #7,($1C,A0)
            movem.l D0/A0,-(SP)
            movea.l A0,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L32:
            tst.l   (A0)
            dbra    D0,.L32
            movem.l (SP)+,D0/A0
            movea.l (SP)+,A0
            tst.l   (SP)+
            movea.l (SP)+,A0
            andi.b  #6,D0
            lsr.b   #1,D0
            or.b    D0,D4
            move.b  D4,(-$49,A6)
            cmpi.b  #$3F,D4
            beq.b   .L37
            cmpi.b  #$17,D4
            bne.b   .L33
            move.b  #8,D4
            bra.b   .L39
.L33:
            cmpi.b  #$30,D4
            bne.b   .L34
            move.b  #9,D4
            bra.b   .L39
.L34:
            cmpi.b  #0,D4
            bne.b   .L35
            move.b  #9,D4
            bra.b   .L39
.L35:
            cmpi.b  #$14,D4
            bne.b   .L36
            move.b  #4,D4
            bra.b   .L39
.L36:
            cmpi.b  #$2D,D4
            bne.b   .L37
            move.b  #$A,D4
            bra.b   .L39
.L37:
            subq.w  #4,SP
            movea.l SP,A0
            move.w  #4,D0
            swap    D0
            move.w  #$FC,D0
            _ReadXPRam
            move.l  (SP)+,D0
            cmpi.l  #'RNIN',D0
            bne.b   .L38
            move.b  #6,D4
            move.b  #6,(-$49,A6)
            bra.b   .L39
.L38:
            moveq   #0,D7
            moveq   #0,D6
            move.b  #$A0,D5
            bra.b   .L40
.L39:
            lea     ModeList.L16,A0
            lea     (0,A0,D4.w*8),A0
            move.l  0.w(A0),D7
            move.b  (5,A0,D2.w),D5
            moveq   #0,D6
            move.b  D4,D6
.L40:
            lea     (-$38,A6),A0
            lea     (-$40,A6),A2
            move.l  A2,(A0)
            _sReadPRAMrec
            move.b  (-$49,A6),(5,A2)
            move.b  (6,A2),(-$4A,A6)
            bclr    #1,(6,A2)
            bclr    #1,(-$4A,A6)
            tst.b   (-$4B,A6)
            beq.b   .L45
            bset    #1,(6,A2)
            bset    #1,(-$4A,A6)
            tst.b   (-$43,A6)
            bne.b   .L41
            move.l  ($2C,A3),D0
            andi.w  #$FFF,D0
            moveq   #9,D1
            lsr.w   D1,D0
            cmpi.b  #2,D0
            blt.b   .L41
            bset    #2,(6,A2)
            bset    #2,(-$4A,A6)
            bra.b   .L42
.L41:
            btst    #2,(-$4A,A6)
            beq.b   .L45
.L42:
            cmpi.b  #$CD,D5
            beq.b   .L43
            cmpi.b  #$CF,D5
            beq.b   .L44
            bra.b   .L45
.L43:
            move.b  #$ED,D5
            bra.b   .L45
.L44:
            move.b  #$EF,D5
.L45:
            cmp.b   (4,A2),D5
            beq.b   .L48
            move.b  D5,(4,A2)
            move.b  D5,(3,A2)
            move.b  #$80,(2,A2)
            cmpi.b  #$C2,D5
            beq.b   .L46
            cmpi.b  #$C3,D5
            beq.b   .L46
            bra.b   .L47
.L46:
            bclr    #0,(6,A2)
            bclr    #0,(-$4A,A6)
            bra.b   .L48
.L47:
            bset    #0,(6,A2)
            bset    #0,(-$4A,A6)
.L48:
            move.l  A2,(4,A0)
            _sPutPRAMRec
            move.b  (3,A2),D5
            tst.l   D7
            beq.b   .L50
            tst.b   D2
            beq.b   .L50
            cmpi.b  #1,D2
            bne.b   .L49
            andi.l  #$FFFFFEFE,D7
            bra.b   .L50
.L49:
            andi.l  #$FEFE,D7
.L50:
            lea     ModeList,A1
            move.w  (A1)+,D1
.L51:
            move.b  (A1)+,($32,A0)
            cmp.b   ($32,A0),D5
            beq.b   .L54
            tst.l   D7
            beq.b   .L53
            moveq   #3,D3
.L52:
            cmp.b   ($32,A0),D7
            beq.b   .L55
            rol.l   #8,D7
            dbra    D3,.L52
.L53:
            _sDeleteSRTRec
.L54:
            dbra    D1,.L51
            bra.b   .L56
.L55:
            move.l  #1,($18,A0)
            clr.l   (4,A0)
            _sSetsRsrcState
            bra.b   .L54
.L56:
            cmpi.b  #$A0,D5
            bne.b   .L57
            bra.w   .L96
.L57:
            moveq   #0,D4
            cmpi.b  #$C4,D5
            beq.w   .L58
            cmpi.b  #$C5,D5
            beq.w   .L58
            cmpi.b  #$CE,D5
            beq.w   .L58
            cmpi.b  #$CF,D5
            beq.b   .L58
            cmpi.b  #$EF,D5
            beq.b   .L58
            cmpi.b  #$C6,D5
            beq.b   .L58
            cmpi.b  #$C7,D5
            beq.b   .L58
            cmpi.b  #$EA,D5
            beq.b   .L58
            cmpi.b  #$EB,D5
            beq.b   .L58
            move.w  #$10,D4
            cmpi.b  #$D0,D5
            beq.b   .L58
            cmpi.b  #$D1,D5
            beq.b   .L58
            cmpi.b  #$D2,D5
            beq.b   .L58
            cmpi.b  #$D3,D5
            beq.b   .L58
            addi.w  #$10,D4
            cmpi.b  #$D9,D5
            beq.b   .L58
            cmpi.b  #$DB,D5
            beq.b   .L58
            addi.w  #$10,D4
            cmpi.b  #$D4,D5
            beq.b   .L58
            cmpi.b  #$D5,D5
            beq.b   .L58
            cmpi.b  #$D6,D5
            beq.b   .L58
            cmpi.b  #$D7,D5
            beq.b   .L58
            addi.w  #$10,D4
            cmpi.b  #$DD,D5
            beq.b   .L58
            cmpi.b  #$DF,D5
            beq.b   .L58
            bra.b   .L59
.L58:
            move.w  #$34,D0
            _NewPtrSysClear
            move.w  #$34,D0
            movea.l UnivInfoPtr,A1
            move.l  A1,D1
            sub.l   A0,D1
            exg     A0,A1
            _BlockMove
            move.l  A1,UnivInfoPtr
            add.l   D1,(A1)
            add.l   D1,(4,A1)
            add.l   D1,(8,A1)
            add.l   D1,($C,A1)
            add.l   D1,($28,A1)
            add.l   D1,($2C,A1)
            add.l   D1,($30,A1)
            addi.w  #$10,D4
            add.l   D4,(8,A1)
.L59:
            lea     (-$38,A6),A0
            move.b  D5,($32,A0)
            _sRsrcInfo
            move.b  #$7E,($32,A0)
            _sFindStruct
            move.b  D5,($32,A0)
            _sGetBlock
            movea.l (A0),A1
            move.l  A1,(-$48,A6)
            moveq   #0,D0
            movea.l A3,A2
            move.l  A0,-(SP)
            movea.l A3,A0
            tst.b   (-$43,A6)
            bne.b   .L60
            ori.l   #$800,($10,A0)
.L60:
            movea.l (SP)+,A0
            lea     ($300,A2),A2
            move.w  #$F,D1
.L61:
            move.b  (A1)+,D0
            move.l  D0,(A2)
            lea     ($10,A2),A2
            dbra    D1,.L61
            addq.l  #4,A1
            movea.l A3,A2
            move.w  #4,D1
.L62:
            move.w  (A1)+,D0
            move.l  D0,(A2)+
            dbra    D1,.L62
            move.l  A0,-(SP)
            movea.l A3,A0
            tst.b   (-$43,A6)
            bne.b   .L63
            ori.l   #$800,($10,A0)
.L63:
            movea.l (SP)+,A0
            movea.l A3,A2
            lea     ($100,A2),A2
            move.w  (A1)+,D0
            move.l  D0,(A2)
            lea     ($24,A2),A2
            move.w  #$11,D1
.L64:
            move.w  (A1)+,D0
            move.l  D0,(A2)+
            dbra    D1,.L64
            movea.l A3,A2
            clr.l   ($200,A3)
            lea     ($220,A2),A2
            move.w  (A1)+,D0
            move.l  D0,(A2)
            nop
            tst.l   ($200,A3)
            tst.b   (-$4B,A6)
            beq.b   .L65
            move.w  (A1)+,D0
            move.l  D0,($168,A3)
            move.w  (A1)+,D0
            move.l  D0,($140,A3)
            move.w  (A1)+,D0
            move.l  D0,($144,A3)
            bra.b   .L66
.L65:
            addq.w  #6,A1
.L66:
            btst    #0,(-$4A,A6)
            bne.b   .L67
            movea.l VIA2,A0
            bclr    #7,($1E00,A0)
.L67:
            move.l  ($10,A3),D0
            bfextu  D0{31:1},D0
            bne.b   .L68
            btst    #3,(-$4A,A6)
            beq.b   .L70
            moveq   #1,D0
            bra.b   .L69
.L68:
            moveq   #0,D0
.L69:
            move.l  D0,($18,A3)
.L70:
            move.l  A0,-(SP)
            movea.l A3,A0
            adda.w  #$20,A0
            move.l  #3,(A0)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L71:
            tst.l   (A0)
            dbra    D0,.L71
            movem.l (SP)+,D0/A0
            move.l  #7,(A0)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L72:
            tst.l   (A0)
            dbra    D0,.L72
            movem.l (SP)+,D0/A0
            move.l  #3,(A0)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L73:
            tst.l   (A0)
            dbra    D0,.L73
            movem.l (SP)+,D0/A0
            move.l  #2,(A0)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L74:
            tst.l   (A0)
            dbra    D0,.L74
            movem.l (SP)+,D0/A0
            clr.l   (A0)
            movem.l D0/A0,-(SP)
            movea.l A3,A0
            adda.w  #$2C,A0
            moveq   #3,D0
.L75:
            tst.l   (A0)
            dbra    D0,.L75
            movem.l (SP)+,D0/A0
            movea.l (SP)+,A0
            movea.l UnivInfoPtr,A2
            adda.l  (8,A2),A2
            movea.l (4,A2),A2
            moveq   #-1,D3
            cmpi.b  #$C2,D5
            beq.b   .L76
            cmpi.b  #$C3,D5
            beq.b   .L76
            cmpi.b  #$D9,D5
            beq.b   .L77
            cmpi.b  #$DB,D5
            beq.b   .L77
            cmpi.b  #$DD,D5
            beq.b   .L77
            cmpi.b  #$DF,D5
            bra.b   .L80
.L76:
            move.w  #$200,D0
            bra.b   .L78
.L77:
            move.w  #$400,D0
.L78:
            suba.w  D0,A2
            lsr.w   #2,D0
            subq.w  #1,D0
.L79:
            move.l  D3,(A2)+
            dbra    D0,.L79
.L80:
            move.w  (4,A1),D1
            bra.b   .L83
.L81:
            move.w  (6,A1),D0
.L82:
            move.l  D3,(A2)+
            dbra    D0,.L82
            adda.w  ($A,A1),A2
.L83:
            dbra    D1,.L81
            move.l  #$AAAAAAAA,D4
            move.w  (A1),D1
.L84:
            move.w  (8,A1),D0
            bra.b   .L86
.L85:
            move.l  D3,(A2)+
.L86:
            dbra    D0,.L85
            move.w  (2,A1),D0
.L87:
            move.l  D4,(A2)+
            cmpi.b  #$EA,D5
            beq.b   .L88
            cmpi.b  #$EB,D5
            beq.b   .L88
            move.l  D4,(A2)+
.L88:
            dbra    D0,.L87
            not.l   D4
            move.w  (8,A1),D0
            bra.b   .L90
.L89:
            move.l  D3,(A2)+
.L90:
            dbra    D0,.L89
            adda.w  ($A,A1),A2
            dbra    D1,.L84
            move.w  (4,A1),D1
            cmpi.b  #$D9,D5
            beq.b   .L91
            cmpi.b  #$DB,D5
            beq.b   .L91
            cmpi.b  #$DD,D5
            beq.b   .L91
            cmpi.b  #$DF,D5
            bra.b   .L92
.L91:
            addq.w  #1,D1
.L92:
            bra.b   .L95
.L93:
            move.w  (6,A1),D0
.L94:
            move.l  D3,(A2)+
            dbra    D0,.L94
            adda.w  ($A,A1),A2
.L95:
            dbra    D1,.L93
            clr.l   ($200,A3)
            lea     ($210,A3),A3
            moveq   #0,D0
            lea     ModeList.L17,A0
            lea     (0,A0,D6.w*8),A0
            move.b  (1,A0),D0
            move.l  D0,(A3)
            move.b  (3,A0),D0
            move.l  D0,(A3)
            move.b  (5,A0),D0
            move.l  D0,(A3)
            move.b  (A0),D0
            move.l  D0,(A3)
            move.b  (2,A0),D0
            move.l  D0,(A3)
            move.b  (4,A0),D0
            move.l  D0,(A3)
            movea.l (-$48,A6),A0
            _DisposPtr
.L96:
            move.b  (-$44,A6),D0
            _SwapMMUMode
            bra.w   PrimaryInit.L32
Blast:
            movea.l UnivInfoPtr,A0
            adda.l  (8,A0),A0
            movea.l (4,A0),A0
            move.l  #$AAAAAAAA,D4
            move.w  (A1),D3
            move.w  (4,A1),D2
            moveq   #1,D0
            _SwapMMUMode
.NxtRow:
            move.w  (2,A1),D1
.NxtWord:
            move.l  D4,(A0)+
            dbra    D1,.NxtWord
            adda.w  D3,A1
            not.l   D4
            dbra    D2,.NxtRow
            _SwapMMUMode
            rts
.L3:
            dc.w    $000D,$0102,$0304,$0608,$0D0E,$0F10,$1112,$1500
.L4:
            dc.w    $000C,$000D,$0102,$0305,$070C,$0F11,$1400
.L5:
            dc.w    $0002,$0E10
            dc.b    $00
            dc.b    $00
.L6:
            dc.w    0,$0013,$0365
.L7:
            dc.w    0,$000F,$017F
.L8:
            dc.w    0,$0013,$01DF
.L9:
            dc.w    0,$000F,$0155
.L10:
            dc.w    0,$0013,$018F
.L11:
            dc.w    0,$000F,$0155
.L12:
            dc.w    $03B0,$0013,$01DF
.L13:
            dc.w    $03B0,$0013,$01DF
.L14:
            dc.w    $03B8,$0011,$017F,$01B0,$0013,$01DF,$01B0,$0013
            dc.w    $01DF,$01B8,$0011,$017F
ModeList:
            dc.w    $003B,$A2AA,$B2BA,$A6AE,$B6A3,$AB86,$8182,$8796
            dc.w    $9E8E,$9189,$929A,$8A97,$9F8F,$C0C1,$C2C3,$C4C5
            dc.w    $C6C7,$C8C9,$CACB,$CCCD,$CECF,$D9D0,$D1DB,$D2D3
            dc.b    $DD,$D4,$D5,$DF,$D6,$D7,$EA,$EB,$ED,$EF,$E0,$E1,$E2
            dc.b    $00
            dc.b    $00
            dc.b    $00
.L16:
            ds.b    5
            dc.b    $CF,$CF,$CE
            ds.b    5
            dc.b    $C1,$C1,$C0
            ds.b    5
            dc.b    $C3,$C3,$C2
            ds.b    5
            dc.b    $C5,$C5,$C4,$D9,$DB,$D1,$D3,$00,$D9,$D9,$D0
            ds.b    5
            dc.b    $CD,$CD,$CC
            ds.b    5
            dc.b    $C9,$C8,$C8
            ds.b    10
            dc.w    $CBEB,$00CB,$CACA,$DDDF,$D5D7,$00DD,$DDD4
            ds.b    5
            dc.b    $C7,$C6,$C6
.L17:
            dc.w    $00FF,$00F7,$00D6,0,$00FF,$00FF,$00FF,0
            dc.w    $05FF,$05FF,$05FF,0,$00FF,$00FF,$00FF,0
            dc.w    $00FF,$00FF,$00FF,0,$00FF,$00FF,$00FF,0
            dc.w    $00FF,$00FF,$00FF
            ds.b    11
            dc.b    $FF,$00,$FF,$00,$FF,$00,$00,$00,$FF,$00,$FF,$00,$FF,$00,$00,$00
            dc.b    $FF,$00,$F7,$00,$D6,$00,$00
.L18:
            dc.w    $0F01,$0100,$0903,0,$0002,$0506,$0401
            ds.b    7
            dc.b    $08,$00,$00,$01,$00,$06,$1E,$00,$30,$0F,$F2,$02,$6E,$01,$90,$00
            dc.b    $30,$03,$1F,$00,$5F,$00,$6B,$00,$83,$00,$88,$03,$08,$03,$1E,$04
            dc.b    $1A,$04,$18,$00,$02,$00,$07,$00,$44,$04,$04,$04,$08,$00,$2A,$00
            dc.b    $80
            dc.b    $00,$00,$00,$00,$00,$00
