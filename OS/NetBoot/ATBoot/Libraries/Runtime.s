            move.l  (4,SP),D0
            move.l  (8,SP),D1
I_MUL4:
            move.l  D2,-(SP)
            move.l  D0,D2
            mulu.w  D1,D2
            movea.l D2,A0
            move.l  D1,D2
            swap    D2
            mulu.w  D0,D2
            swap    D0
            mulu.w  D0,D1
            add.w   D1,D2
            swap    D2
            clr.w   D2
            adda.l  D2,A0
            move.l  A0,D0
            move.l  (SP)+,D2
            rts
            move.l  (4,SP),D1
            move.l  (8,SP),D0
I_DIV4:
            jsr     I_DIVMOD
            move.l  D1,D0
            rts
            move.l  (4,SP),D1
            move.l  (8,SP),D0
I_DIVMOD:
            movem.l D5-D6,-(SP)
            move.l  D0,D5
            bpl.b   .L1
            neg.l   D0
.L1:
            move.l  D1,D6
            bpl.b   .L2
            neg.l   D1
.L2:
            jsr     U_DIVMOD
            tst.l   D5
            bpl.b   .L3
            neg.l   D0
.L3:
            eor.l   D5,D6
            bpl.b   .L4
            neg.l   D1
.L4:
            movem.l (SP)+,D5-D6
            rts
            move.l  (4,SP),D1
            move.l  (8,SP),D0
U_DIVMOD:
            movem.l D2-D4,-(SP)
            move.l  D1,D2
            swap    D2
            tst.w   D2
            bne.b   .L2
            move.w  D0,D3
            clr.w   D0
            swap    D0
            beq.b   .L1
            divu.w  D1,D0
            move.w  D0,D2
.L1:
            swap    D2
            move.w  D3,D0
            divu.w  D1,D0
            move.w  D0,D2
            move.l  D2,D1
            clr.w   D0
            swap    D0
            bra.b   .L5
.L2:
            move.l  D0,D2
            clr.w   D0
            swap    D0
            swap    D2
            clr.w   D2
            move.l  D1,D3
            moveq   #0,D1
            moveq   #$F,D4
.L3:
            add.l   D2,D2
            addx.l  D0,D0
            add.l   D1,D1
            cmp.l   D3,D0
            blt.b   .L4
            sub.l   D3,D0
            addq.b  #1,D1
.L4:
            dbra    D4,.L3
.L5:
            movem.l (SP)+,D2-D4
            rts
