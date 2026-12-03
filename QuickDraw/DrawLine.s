DrawLine:
            link.w  A6,#-$14C
            movem.l D0-D7/A1-A5,-(SP)
            move.l  SP,(-$124,A6)
            move.l  A5,(-$13C,A6)
            clr.l   (-$20,A6)
            movea.l (A5),A0
            move.l  (-$82,A0),(-$148,A6)
            movea.l (A0),A3
            tst.w   ($42,A3)
            blt.w   .L33
            move.l  A3,(-$140,A6)
            move.l  SP,D1
            andi.b  #$FC,D1
            movea.l D1,SP
            lea     (2,A3),A1
            lea     (-$F4,A6),A2
            jsr     ([$1A08.w])
            move.l  D1,(-$14C,A6)
            move.b  D2,(-$144,A6)
            lea     ShftTbl,A0
            move.w  (-$D4,A6),D0
            moveq   #0,D1
            move.b  (0,A0,D0.w),D1
            move.w  D1,(-$76,A6)
            lea     ($3A,A3),A0
            move.l  A0,(-$9C,A6)
            move.w  ($38,A3),D0
            bset    #3,D0
            moveq   #$10,D1
            btst    #5,D0
            beq.b   .L1
            cmpi.w  #$3A,D0
            beq.b   .L2
            moveq   #$30,D1
.L1:
            cmp.w   D1,D0
            bgt.w   .L33
.L2:
            move.w  D0,(-$98,A6)
            tst.w   (6,A3)
            smi     (-$A6,A6)
            move.b  HiliteMode,-(SP)
            clr.b   (-$101,A6)
            jsr     ([$1A10.w])
            move.b  (SP)+,HiliteMode
            movea.l A3,A5
            movea.l ($1C,A5),A2
            movea.l (A2),A2
            movea.l ($18,A5),A3
            movea.l (A3),A3
            movem.w (8,A6),D1-D4
            cmp.w   D3,D1
            ble.b   .L3
            exg     D1,D3
.L3:
            cmp.w   D4,D2
            ble.b   .L4
            exg     D2,D4
.L4:
            add.w   ($36,A5),D4
            add.w   ($34,A5),D3
            movem.w D1-D4,(-$120,A6)
            pea     (-$120,A6)
            pea     (-$EE,A6)
            pea     (2,A2)
            pea     (2,A3)
            move.w  #4,-(SP)
            pea     (-$74,A6)
            jsr     ([$1A84.w])
            beq.w   .L33
            movea.l (-$13C,A6),A5
            tst.b   (-$144,A6)
            beq.b   .L5
            pea     (-$74,A6)
            move.l  (-$14C,A6),-(SP)
            jsr     ([$F54.w])
.L5:
            movea.l (-$140,A6),A5
            clr.b   (-$142,A6)
            cmpi.w  #$A,(A2)
            bne.b   .L10
            cmpi.w  #$A,(A3)
            beq.b   .L6
            move.l  ($18,A5),-(SP)
            pea     (-$74,A6)
            move.w  #$FFFF,-(SP)
            jsr     ([$1AA4.w])
            blt.w   .L32
            bgt.b   .L10
.L6:
            btst    #5,(-$97,A6)
            bne.b   .L10
            movea.l (-$9C,A6),A0
            tst.b   (-$A6,A6)
            beq.b   .L7
            movea.l (A0),A0
            movea.l (A0),A0
            tst.w   (A0)
            bne.b   .L10
            movea.l (6,A0),A0
            movea.l (A0),A0
.L7:
            move.l  (A0)+,D0
            cmp.l   (A0)+,D0
            bne.b   .L10
            not.l   D0
            beq.b   .L8
            not.l   D0
            bne.b   .L10
            eori.w  #4,(-$98,A6)
.L8:
            st      (-$142,A6)
            moveq   #7,D0
            and.w   (-$98,A6),D0
            move.b  .L9(PC,D0.w),D0
            bmi.w   .L32
            move.w  D0,(-$98,A6)
            bra.b   .L10
.L9:
            dc.w    0,$0102,$02FF,$FFFF
.L10:
            movem.w (8,A6),D1-D4
            cmp.w   D2,D4
            beq.b   .L11
            cmp.w   D1,D3
            bgt.b   .L14
            blt.b   .L13
.L11:
            tst.b   (-$142,A6)
            beq.b   .L12
            cmpi.l  #$10001,($34,A5)
            bne.b   .L12
            jmp     ([$1C70.w])
.L12:
            pea     (2,A5)
            clr.l   -(SP)
            pea     (2,A5)
            pea     (-$74,A6)
            clr.l   -(SP)
            pea     (-$74,A6)
            move.w  ($38,A5),-(SP)
            ori.w   #8,(SP)
            pea     ($3A,A5)
            move.l  ($1C,A5),-(SP)
            move.l  ($18,A5),-(SP)
            move.l  (-$148,A6),-(SP)
            movea.l (-$13C,A6),A5
            clr.w   -(SP)
            jsr     ([$1A9C.w])
            bra.w   .L32
.L13:
            exg     D1,D3
            exg     D2,D4
.L14:
            move.w  D3,D0
            add.w   ($34,A5),D0
            cmp.w   (-$74,A6),D0
            ble.w   .L32
            cmp.w   (-$70,A6),D1
            bge.w   .L32
            move.w  D2,(-$12C,A6)
            move.w  #$8000,(-$12A,A6)
            move.l  (-$12C,A6),(-$130,A6)
            move.w  ($36,A5),D0
            ble.w   .L32
            add.w   D0,(-$130,A6)
            move.w  ($34,A5),D6
            ble.w   .L32
            sub.w   D2,D4
            sub.w   D1,D3
            ext.l   D3
            moveq   #0,D7
            move.w  D4,D7
            swap    D7
            divs.l  D3,D7
            move.l  D7,(-$134,A6)
            move.l  D7,D5
            cmpi.w  #1,D6
            beq.b   .L15
            ext.l   D6
            dc.w    $4C06,$5805
.L15:
            suba.l  A2,A2
            move.l  D7,D0
            asr.l   #1,D0
            add.l   D0,(-$12C,A6)
            add.l   D0,(-$130,A6)
            tst.l   D7
            bmi.b   .L18
            sub.l   D5,(-$12C,A6)
            cmpi.l  #$10000,D7
            bgt.b   .L17
            beq.b   .L16
            add.l   D7,(-$12C,A6)
            addq.w  #1,A2
            bra.b   .L20
.L16:
            addq.w  #1,A2
.L17:
            subq.w  #1,(-$130,A6)
            bra.b   .L20
.L18:
            sub.l   D5,(-$130,A6)
            cmpi.l  #$FFFF0000,D7
            blt.b   .L19
            add.l   D7,(-$130,A6)
            subq.w  #1,A2
            bra.b   .L20
.L19:
            addq.w  #1,(-$12C,A6)
.L20:
            movem.w (-$74,A6),D1-D4
            cmp.w   (-$120,A6),D1
            beq.b   .L21
            move.w  D1,D0
            sub.w   (-$120,A6),D0
            ext.l   D0
            move.l  D7,D5
            dc.w    $4C00,$5805,$DBAE,$FED4,$DBAE,$FED0
.L21:
            tst.b   (-$142,A6)
            beq.b   .L22
            cmp.w   (-$11E,A6),D2
            bgt.b   .L22
            cmp.w   (-$11A,A6),D4
            blt.b   .L22
            cmpi.l  #$10001,($34,A5)
            bne.b   .L22
            jmp     ([$1C74.w])
.L22:
            move.w  (-$76,A6),D5
            sub.w   (-$EC,A6),D2
            ext.l   D2
            lsl.l   D5,D2
            andi.l  #$FFFFFFE0,D2
            move.l  D2,D1
            lsr.l   #3,D1
            move.w  D1,(-$90,A6)
            lsr.l   D5,D2
            add.w   (-$EC,A6),D2
            move.w  D2,(-$E,A6)
            tst.b   (-$142,A6)
            bne.w   .L24
            sub.w   D2,D4
            move.w  D4,D0
            ext.l   D4
            lsl.l   D5,D4
            subq.l  #1,D4
            lsr.l   #5,D4
            move.w  D4,(-$10,A6)
            lsr.w   #5,D0
            addq.w  #1,D0
            lsl.w   D5,D0
            subq.w  #1,D0
.L23:
            clr.l   -(SP)
            dbra    D0,.L23
            move.l  SP,(-8,A6)
            lea     .L32,A0
            move.l  A0,(-$80,A6)
            move.l  Lo3Bytes,(-$84,A6)
            clr.l   (-$7C,A6)
            clr.l   (-$C,A6)
            move.l  ($18,A5),-(SP)
            move.l  ($1C,A5),-(SP)
            move.l  #1,-(SP)
            jsr     ([$1A34.w])
.L24:
            move.w  (-$74,A6),D1
            sub.w   (-$EE,A6),D1
            move.w  (-$F0,A6),D0
            andi.w  #$7FFF,D0
            move.w  D0,(-$7C,A6)
            muls.w  D0,D1
            add.l   (-$F4,A6),D1
            move.w  (-$E,A6),D2
            sub.w   (-$EC,A6),D2
            move.w  (-$76,A6),D7
            lsl.w   D7,D2
            lsr.w   #3,D2
            ext.l   D2
            add.l   D2,D1
            move.l  D1,(-$138,A6)
            move.w  (-$E,A6),D1
            sub.w   D1,(-$12C,A6)
            sub.w   D1,(-$130,A6)
            sub.w   D1,(-$72,A6)
            sub.w   D1,(-$6E,A6)
            tst.b   (-$142,A6)
            beq.b   .L26
            move.w  (-$98,A6),D2
            jsr     ([$1A30.w])
            lea     (-$74,A6),A3
            move.l  (-$134,A6),D7
            movea.l (-$138,A6),A5
            move.l  (-$A0,A6),D4
            move.l  (-$A4,A6),D5
            move.w  (-$70,A6),D6
            sub.w   (-$74,A6),D6
            subq.w  #1,D6
            moveq   #1,D0
            jsr     ([$574.w])
            move.b  D0,(-$102,A6)
.L25:
            move.w  (-$12C,A6),D1
            move.w  (-$130,A6),D2
            movea.l A5,A1
            move.w  (-$76,A6),D0
            jsr     ([$1A2C.w])
            adda.w  (-$7C,A6),A5
            add.l   D7,(-$12C,A6)
            add.l   D7,(-$130,A6)
            dbra    D6,.L25
            bra.w   .L31
.L26:
            moveq   #0,D7
            move.w  (-$98,A6),D2
            btst    #5,D2
            bne.b   .L27
            bclr    #2,D2
            beq.b   .L27
            not.l   D7
.L27:
            movea.l (-$13C,A6),A5
            jsr     ([$1A54.w])
            move.w  (-$8E,A6),D1
            bne.b   .L28
            moveq   #$F,D6
            moveq   #4,D1
            move.w  D1,(-$8E,A6)
            move.w  #3,(-$8C,A6)
            move.w  #$3F,(-$8A,A6)
            bra.b   .L29
.L28:
            moveq   #0,D6
            move.w  (-$8A,A6),D6
            addq.w  #1,D6
            divu.w  (-$8E,A6),D6
            subq.w  #1,D6
.L29:
            and.w   (-$74,A6),D6
            mulu.w  D1,D6
            move.l  D6,(-$96,A6)
            move.w  (-$98,A6),D2
            jsr     ([$1A94.w])
            moveq   #1,D0
            jsr     ([$574.w])
            move.b  D0,(-$102,A6)
            move.w  (-$74,A6),(-4,A6)
            movea.l (-$138,A6),A5
            move.l  (-$A0,A6),D4
            move.l  (-$A4,A6),D5
            move.l  (-$134,A6),D7
.L30:
            jsr     ([-$1C.w,A6])
            lea     (-$74,A6),A3
            lea     ([-$88.w,A6],D6.l),A0
            move.l  (A0),D6
            move.w  (-$12C,A6),D1
            move.w  (-$130,A6),D2
            movea.l A5,A1
            movea.l (-8,A6),A2
            move.w  (-$76,A6),D0
            jsr     ([$1A2C.w])
            move.l  (-$96,A6),D6
            add.w   (-$8E,A6),D6
            and.w   (-$8A,A6),D6
            move.l  D6,(-$96,A6)
            adda.w  (-$7C,A6),A5
            add.l   D7,(-$12C,A6)
            add.l   D7,(-$130,A6)
            addq.w  #1,(-4,A6)
            move.w  (-4,A6),D0
            cmp.w   (-$70,A6),D0
            blt.b   .L30
.L31:
            move.b  (-$102,A6),D0
            jsr     ([$574.w])
.L32:
            movea.l (-$13C,A6),A5
            tst.b   (-$144,A6)
            beq.b   .L33
            jsr     ([$F4C.w])
.L33:
            bset    #7,HiliteMode
            movea.l (-$124,A6),SP
            movem.l (SP)+,D0-D7/A1-A5
            unlk    A6
            rtd     #8
            CNOP    0,16
FASTLINE:
            moveq   #1,D0
            move.w  D1,-(SP)
            jsr     ([$574.w])
            move.w  (SP)+,D1
            move.b  D0,(-$102,A6)
            cmp.w   D1,D3
            bne.w   .L12
            bsr.w   HVSETUP
            moveq   #-1,D6
            lsr.l   D0,D6
            move.w  (-$6E,A6),D2
            sub.w   (-$EC,A6),D2
            ext.l   D2
            lsl.l   D3,D2
            moveq   #$1F,D0
            and.l   D2,D0
            moveq   #-1,D3
            lsr.l   D0,D3
            not.l   D3
            lsr.l   #5,D2
            cmpi.w  #1,(-$98,A6)
            blt.b   .L1
            beq.b   .L7
            move.l  (-$A4,A6),D5
            bra.b   .L2
.L1:
            move.l  (-$A0,A6),D5
.L2:
            sub.w   D1,D2
            beq.b   .L6
            move.l  D5,D1
            and.l   D6,D1
            not.l   D6
            and.l   (A4),D6
            or.l    D1,D6
            move.l  D6,(A4)+
            subq.w  #1,D2
            beq.b   .L5
            bra.b   .L4
.L3:
            move.l  D5,(A4)+
.L4:
            move.l  D5,(A4)+
            subq.w  #2,D2
            bgt.b   .L3
            beq.b   .L4
.L5:
            and.l   D3,D5
            not.l   D3
            and.l   (A4),D3
            or.l    D5,D3
            move.l  D3,(A4)
            bra.w   DrawLine.L31
            CNOP    0,16
.L6:
            and.l   D3,D6
            and.l   D6,D5
            not.l   D6
            and.l   (A4),D6
            or.l    D5,D6
            move.l  D6,(A4)
            bra.w   DrawLine.L31
.L7:
            sub.w   D1,D2
            beq.b   .L11
            eor.l   D6,(A4)+
            subq.w  #1,D2
            beq.b   .L10
            bra.b   .L9
.L8:
            not.l   (A4)+
.L9:
            not.l   (A4)+
            subq.w  #2,D2
            bgt.b   .L8
            beq.b   .L9
.L10:
            eor.l   D3,(A4)
            bra.w   DrawLine.L31
.L11:
            and.l   D3,D6
            eor.l   D6,(A4)
            bra.w   DrawLine.L31
            CNOP    0,16
.L12:
            bsr.b   HVSETUP
            moveq   #-1,D2
            lsr.l   D0,D2
            move.l  D2,D0
            move.w  (-$D4,A6),D1
            lsr.l   D1,D0
            not.l   D0
            and.l   D0,D2
            move.w  (-$70,A6),D1
            sub.w   (-$74,A6),D1
            subq.w  #1,D1
            cmpi.w  #1,(-$98,A6)
            blt.b   .L13
            beq.b   .L16
            move.l  (-$A4,A6),D5
            bra.b   .L14
.L13:
            move.l  (-$A0,A6),D5
.L14:
            beq.b   .L18
            move.l  D5,D0
            not.l   D0
            beq.b   .L17
            and.l   D2,D5
            not.l   D2
.L15:
            move.l  D2,D3
            and.l   (A4),D3
            or.l    D5,D3
            move.l  D3,(A4)
            adda.w  D7,A4
            dbra    D1,.L15
            bra.w   DrawLine.L31
            dc.w    0
.L16:
            eor.l   D2,(A4)
            adda.w  D7,A4
            dbra    D1,.L16
            bra.w   DrawLine.L31
            CNOP    0,16
.L17:
            or.l    D2,(A4)
            adda.w  D7,A4
            dbra    D1,.L17
            bra.w   DrawLine.L31
            CNOP    0,16
.L18:
            not.l   D2
.L19:
            and.l   D2,(A4)
            adda.w  D7,A4
            dbra    D1,.L19
            bra.w   DrawLine.L31
            dc.w    0
HVSETUP:
            movea.l (-$F4,A6),A4
            move.w  (-$74,A6),D0
            sub.w   (-$EE,A6),D0
            move.w  (-$F0,A6),D7
            andi.w  #$7FFF,D7
            muls.w  D7,D0
            adda.l  D0,A4
            move.w  (-$72,A6),D0
            sub.w   (-$EC,A6),D0
            ext.l   D0
            move.w  (-$76,A6),D3
            ext.l   D3
            lsl.l   D3,D0
            move.l  D0,D1
            lsr.l   #5,D1
            lea     (0,A4,D1.w*4),A4
            andi.w  #$1F,D0
            rts
STEEPBLITTAB:
            dc.l    FASTSLANT.t_4082A110-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A150-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A190-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A1D0-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A210-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A250-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A290-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A2D0-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A310-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A350-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A390-STEEPBLITTAB
            dc.l    FASTSLANT.t_4082A3D0-STEEPBLITTAB
SHALLOWBLITTAB:
            dc.l    FASTSLANT.t_4082A4C0-SHALLOWBLITTAB
            dc.l    FASTSLANT.t_4082A510-SHALLOWBLITTAB
            dc.l    FASTSLANT.t_4082A570-SHALLOWBLITTAB
            dc.l    FASTSLANT.t_4082A570-SHALLOWBLITTAB
            dc.l    FASTSLANT.t_4082A570-SHALLOWBLITTAB
            dc.l    DrawLine.L31-SHALLOWBLITTAB
            dc.l    FASTSLANT.t_4082A5D0-SHALLOWBLITTAB
            dc.l    FASTSLANT.t_4082A620-SHALLOWBLITTAB
            dc.l    FASTSLANT.t_4082A680-SHALLOWBLITTAB
            dc.l    FASTSLANT.t_4082A680-SHALLOWBLITTAB
            dc.l    FASTSLANT.t_4082A680-SHALLOWBLITTAB
            dc.l    DrawLine.L31-SHALLOWBLITTAB
            ds.b    8
FASTSLANT:
            movea.l (-$F4,A6),A4
            move.w  D1,D0
            sub.w   (-$EE,A6),D0
            move.w  (-$F0,A6),D6
            andi.w  #$7FFF,D6
            muls.w  D6,D0
            movea.w D6,A3
            adda.l  D0,A4
            tst.w   A2
            beq.w   .L6
            sub.w   D1,D3
            moveq   #-1,D6
            add.w   D3,D6
            move.l  (-$12C,A6),D5
            move.l  D5,D2
            swap    D2
            sub.w   (-$EC,A6),D2
            ext.l   D2
            move.w  (-$76,A6),D3
            lsl.l   D3,D2
            move.l  D2,D4
            lsr.l   #5,D2
            lsl.l   #2,D2
            adda.l  D2,A4
            andi.w  #$1F,D4
            moveq   #1,D0
            jsr     ([$574.w])
            move.b  D0,(-$102,A6)
            tst.l   D7
            bpl.b   .L1
            neg.w   D7
            not.w   D5
.L1:
            tst.w   D7
            bne.b   .L2
            not.w   D7
            move.w  D7,D5
.L2:
            move.w  (-$D4,A6),D2
            move.l  (-$A0,A6),D1
            moveq   #0,D0
            lea     STEEPBLITTAB,A0
            cmpi.w  #1,(-$98,A6)
            blt.b   .L3
            beq.b   .L4
            move.l  (-$A4,A6),D1
.L3:
            adda.l  (0,A0,D3.w*4),A0
            jmp     (A0)
.L4:
            moveq   #-1,D1
            adda.l  ($18,A0,D3.w*4),A0
            jmp     (A0)
            CNOP    0,16
.t_4082A110:
            tst.l   D7
            bmi.b   .L17
.L18:
            bfins   D1,(A4){D4:D2}
            adda.l  A3,A4
            add.w   D7,D5
            addx.l  D0,D4
            dbra    D6,.L18
            bra.w   DrawLine.L31
            CNOP    0,16
.L17:
            bfins   D1,(A4){D4:D2}
            adda.l  A3,A4
            add.w   D7,D5
            subx.l  D0,D4
            dbra    D6,.L17
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A150:
            tst.l   D7
            bmi.b   .L19
.L20:
            bfins   D1,(A4){D4:2}
            adda.l  A3,A4
            move.l  D0,D2
            add.w   D7,D5
            addx.l  D0,D2
            add.l   D2,D4
            add.l   D2,D4
            dbra    D6,.L20
            bra.w   DrawLine.L31
            CNOP    0,16
.L19:
            bfins   D1,(A4){D4:2}
            adda.l  A3,A4
            move.l  D0,D2
            add.w   D7,D5
            addx.l  D0,D2
            sub.l   D2,D4
            sub.l   D2,D4
            dbra    D6,.L19
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A190:
            tst.l   D7
            bmi.b   .L21
.L22:
            bfins   D1,(A4){D4:4}
            adda.l  A3,A4
            move.l  D0,D2
            add.w   D7,D5
            addx.l  D0,D2
            lsl.l   #2,D2
            add.l   D2,D4
            dbra    D6,.L22
            bra.w   DrawLine.L31
            CNOP    0,16
.L21:
            bfins   D1,(A4){D4:4}
            adda.l  A3,A4
            move.l  D0,D2
            add.w   D7,D5
            addx.l  D0,D2
            lsl.l   #2,D2
            sub.l   D2,D4
            dbra    D6,.L21
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A1D0:
            lsr.l   #3,D4
            tst.l   D7
            bmi.b   .L23
.L24:
            move.b  D1,(0,A4,D4.w)
            adda.l  A3,A4
            add.w   D7,D5
            addx.l  D0,D4
            dbra    D6,.L24
            bra.w   DrawLine.L31
            CNOP    0,16
.L23:
            move.b  D1,(0,A4,D4.w)
            adda.l  A3,A4
            add.w   D7,D5
            subx.l  D0,D4
            dbra    D6,.L23
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A210:
            lsr.l   #4,D4
            tst.l   D7
            bmi.b   .L25
.L26:
            move.w  D1,(0,A4,D4.w*2)
            adda.l  A3,A4
            add.w   D7,D5
            addx.l  D0,D4
            dbra    D6,.L26
            bra.w   DrawLine.L31
            CNOP    0,16
.L25:
            move.w  D1,(0,A4,D4.w*2)
            adda.l  A3,A4
            add.w   D7,D5
            subx.l  D0,D4
            dbra    D6,.L25
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A250:
            lsr.l   #5,D4
            tst.l   D7
            bmi.b   .L27
            move.l  D1,(0,A4,D4.w*4)
            adda.l  A3,A4
            add.w   D7,D5
            addx.l  D0,D4
            dc.b    $51,$CE,$FF,$F4,$60,$00,$FC
            ds.b    9
.L27:
            move.l  D1,(0,A4,D4.w*4)
            adda.l  A3,A4
            add.w   D7,D5
            subx.l  D0,D4
            dbra    D6,.L27
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A290:
            tst.l   D7
            bmi.b   .L28
.L29:
            bfchg   (A4){D4:D2}
            adda.l  A3,A4
            add.w   D7,D5
            addx.l  D0,D4
            dbra    D6,.L29
            bra.w   DrawLine.L31
            CNOP    0,16
.L28:
            bfchg   (A4){D4:D2}
            adda.l  A3,A4
            add.w   D7,D5
            subx.l  D0,D4
            dbra    D6,.L28
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A2D0:
            tst.l   D7
            bmi.b   .L30
.L31:
            bfchg   (A4){D4:2}
            adda.l  A3,A4
            move.l  D0,D2
            add.w   D7,D5
            addx.l  D0,D2
            add.l   D2,D4
            add.l   D2,D4
            dbra    D6,.L31
            bra.w   DrawLine.L31
            CNOP    0,16
.L30:
            bfchg   (A4){D4:2}
            adda.l  A3,A4
            move.l  D0,D2
            add.w   D7,D5
            addx.l  D0,D2
            sub.l   D2,D4
            sub.l   D2,D4
            dbra    D6,.L30
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A310:
            tst.l   D7
            bmi.b   .L32
.L33:
            bfchg   (A4){D4:4}
            adda.l  A3,A4
            move.l  D0,D2
            add.w   D7,D5
            addx.l  D0,D2
            lsl.l   #2,D2
            add.l   D2,D4
            dbra    D6,.L33
            bra.w   DrawLine.L31
            CNOP    0,16
.L32:
            bfchg   (A4){D4:4}
            adda.l  A3,A4
            move.l  D0,D2
            add.w   D7,D5
            addx.l  D0,D2
            lsl.l   #2,D2
            sub.l   D2,D4
            dbra    D6,.L32
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A350:
            lsr.l   #3,D4
            tst.l   D7
            bmi.b   .L34
            eor.b   D1,(0,A4,D4.w)
            adda.l  A3,A4
            add.w   D7,D5
            addx.l  D0,D4
            dc.b    $51,$CE,$FF,$F4,$60,$00,$FB
            ds.b    9
.L34:
            eor.b   D1,(0,A4,D4.w)
            adda.l  A3,A4
            add.w   D7,D5
            subx.l  D0,D4
            dbra    D6,.L34
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A390:
            lsr.l   #4,D4
            tst.l   D7
            bmi.b   .L35
.L36:
            eor.w   D1,(0,A4,D4.w*2)
            adda.l  A3,A4
            add.w   D7,D5
            addx.l  D0,D4
            dbra    D6,.L36
            bra.w   DrawLine.L31
            CNOP    0,16
.L35:
            eor.w   D1,(0,A4,D4.w*2)
            adda.l  A3,A4
            add.w   D7,D5
            subx.l  D0,D4
            dbra    D6,.L35
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A3D0:
            lsr.l   #5,D4
            tst.l   D7
            bmi.b   .L37
.L38:
            eor.l   D1,(0,A4,D4.w*4)
            adda.l  A3,A4
            add.w   D7,D5
            addx.l  D0,D4
            dbra    D6,.L38
            bra.w   DrawLine.L31
            CNOP    0,16
.L37:
            eor.l   D1,(0,A4,D4.w*4)
            adda.l  A3,A4
            add.w   D7,D5
            subx.l  D0,D4
            dbra    D6,.L37
            bra.w   DrawLine.L31
            CNOP    0,16
.L5:
            bra.w   DrawLine.L22
.L6:
            cmp.w   (-$120,A6),D1
            bgt.b   .L5
            cmp.w   (-$11C,A6),D3
            blt.b   .L5
            sub.w   D1,D3
            moveq   #-2,D6
            add.w   D3,D6
            move.w  D2,D0
            tst.l   D7
            bpl.b   .L7
            move.w  D4,D0
.L7:
            sub.w   (-$EC,A6),D0
            ext.l   D0
            move.w  (-$76,A6),D3
            lsl.l   D3,D0
            move.l  D0,D1
            lsr.l   #5,D0
            lsl.l   #2,D0
            adda.l  D0,A4
            andi.w  #$1F,D1
            move.l  D7,D5
            bpl.b   .L8
            neg.l   D5
.L8:
            movea.l D5,A2
            cmpi.l  #$10800,D5
            blt.b   .L5
            clr.w   D5
            swap    D5
            lsl.l   D3,D5
            cmpi.w  #$20,D5
            bge.b   .L5
            sub.w   D2,D4
            move.w  (-$12E,A6),D7
            lsl.l   D3,D4
            add.w   D1,D4
            movea.w D4,A5
            move.l  D1,D4
            tst.l   D7
            bpl.b   .L9
            suba.w  D1,A5
            suba.w  D1,A5
.L9:
            moveq   #1,D0
            jsr     ([$574.w])
            move.b  D0,(-$102,A6)
            moveq   #0,D0
            move.w  (-$6E,A6),D0
            sub.w   (-$12C,A6),D0
            tst.l   D7
            bmi.b   .L10
            move.w  (-$130,A6),D0
            sub.w   (-$72,A6),D0
.L10:
            lsl.l   D3,D0
            moveq   #0,D2
            move.l  (-$A0,A6),D1
            lea     SHALLOWBLITTAB,A0
            cmpi.w  #1,(-$98,A6)
            blt.b   .L11
            beq.b   .L12
            move.l  (-$A4,A6),D1
.L11:
            adda.l  (0,A0,D3.w*4),A0
            jmp     (A0)
.L12:
            adda.l  ($18,A0,D3.w*4),A0
            jmp     (A0)
.t_4082A4C0:
            tst.l   D7
            bmi.b   .L14
.L13:
            bfins   D1,(A4){D4:D0}
            adda.l  A3,A4
            add.l   D0,D4
            move.w  D5,D0
            add.w   A2,D7
            addx.l  D2,D0
            dbra    D6,.L13
            suba.w  D4,A5
            move.w  A5,D0
            bfins   D1,(A4){D4:D0}
            bra.w   DrawLine.L31
            CNOP    0,16
.L14:
            sub.l   D0,D4
            bfins   D1,(A4){D4:D0}
            adda.l  A3,A4
            move.w  D5,D0
            add.w   A2,D7
            addx.l  D2,D0
            dbra    D6,.L14
            adda.w  D4,A5
            move.w  A5,D0
            sub.l   D0,D4
            bfins   D1,(A4){D4:D0}
            bra.w   DrawLine.L31
.t_4082A510:
            tst.l   D7
            bmi.b   .L16
.L15:
            bfins   D1,(A4){D4:D0}
            adda.l  A3,A4
            add.l   D0,D4
            move.l  D2,D0
            add.w   A2,D7
            addx.l  D2,D0
            add.l   D0,D0
            add.l   D5,D0
            dbra    D6,.L15
            suba.w  D4,A5
            move.w  A5,D0
            bfins   D1,(A4){D4:D0}
            bra.w   DrawLine.L31
            CNOP    0,16
.L16:
            sub.l   D0,D4
            bfins   D1,(A4){D4:D0}
            adda.l  A3,A4
            move.l  D2,D0
            add.w   A2,D7
            addx.l  D2,D0
            add.l   D0,D0
            add.l   D5,D0
            dbra    D6,.L16
            adda.w  D4,A5
            move.w  A5,D0
            sub.l   D0,D4
            bfins   D1,(A4){D4:D0}
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A570:
            tst.l   D7
            bmi.b   .L39
.L40:
            bfins   D1,(A4){D4:D0}
            adda.l  A3,A4
            add.l   D0,D4
            move.l  D2,D0
            add.w   A2,D7
            addx.l  D2,D0
            lsl.l   D3,D0
            add.l   D5,D0
            dbra    D6,.L40
            suba.w  D4,A5
            move.w  A5,D0
            bfins   D1,(A4){D4:D0}
            bra.w   DrawLine.L31
            CNOP    0,16
.L39:
            sub.l   D0,D4
            bfins   D1,(A4){D4:D0}
            adda.l  A3,A4
            move.l  D2,D0
            add.w   A2,D7
            addx.l  D2,D0
            lsl.l   D3,D0
            add.l   D5,D0
            dbra    D6,.L39
            adda.w  D4,A5
            move.w  A5,D0
            sub.l   D0,D4
            bfins   D1,(A4){D4:D0}
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A5D0:
            tst.l   D7
            bmi.b   .L41
.L42:
            bfchg   (A4){D4:D0}
            adda.l  A3,A4
            add.l   D0,D4
            move.w  D5,D0
            add.w   A2,D7
            addx.l  D2,D0
            dbra    D6,.L42
            suba.w  D4,A5
            move.w  A5,D0
            bfchg   (A4){D4:D0}
            bra.w   DrawLine.L31
            CNOP    0,16
.L41:
            sub.l   D0,D4
            bfchg   (A4){D4:D0}
            adda.l  A3,A4
            move.w  D5,D0
            add.w   A2,D7
            addx.l  D2,D0
            dbra    D6,.L41
            adda.w  D4,A5
            move.w  A5,D0
            sub.l   D0,D4
            bfchg   (A4){D4:D0}
            bra.w   DrawLine.L31
.t_4082A620:
            tst.l   D7
            bmi.b   .L43
.L44:
            bfchg   (A4){D4:D0}
            adda.l  A3,A4
            add.l   D0,D4
            move.l  D2,D0
            add.w   A2,D7
            addx.l  D2,D0
            add.l   D0,D0
            add.l   D5,D0
            dbra    D6,.L44
            suba.w  D4,A5
            move.w  A5,D0
            bfchg   (A4){D4:D0}
            bra.w   DrawLine.L31
            CNOP    0,16
.L43:
            sub.l   D0,D4
            bfchg   (A4){D4:D0}
            adda.l  A3,A4
            move.l  D2,D0
            add.w   A2,D7
            addx.l  D2,D0
            add.l   D0,D0
            add.l   D5,D0
            dbra    D6,.L43
            adda.w  D4,A5
            move.w  A5,D0
            sub.l   D0,D4
            bfchg   (A4){D4:D0}
            bra.w   DrawLine.L31
            CNOP    0,16
.t_4082A680:
            tst.l   D7
            bmi.b   .L45
.L46:
            bfchg   (A4){D4:D0}
            adda.l  A3,A4
            add.l   D0,D4
            move.l  D2,D0
            add.w   A2,D7
            addx.l  D2,D0
            lsl.l   D3,D0
            add.l   D5,D0
            dbra    D6,.L46
            suba.w  D4,A5
            move.w  A5,D0
            bfchg   (A4){D4:D0}
            bra.w   DrawLine.L31
            CNOP    0,16
.L45:
            sub.l   D0,D4
            bfchg   (A4){D4:D0}
            adda.l  A3,A4
            move.l  D2,D0
            add.w   A2,D7
            addx.l  D2,D0
            lsl.l   D3,D0
            add.l   D5,D0
            dbra    D6,.L45
            adda.w  D4,A5
            move.w  A5,D0
            sub.l   D0,D4
            bfchg   (A4){D4:D0}
            bra.w   DrawLine.L31
            CNOP    0,16
