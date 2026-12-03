memset:
            link.w  A6,#0
            movem.l D6-D7/A3-A4,-(SP)
            move.l  ($10,A6),D6
            move.l  ($C,A6),D7
            movea.l (8,A6),A4
            movea.l A4,A3
            bra.b   .L2
.L1:
            move.b  D7,(A4)+
.L2:
            move.l  D6,D0
            subq.l  #1,D6
            tst.l   D0
            bhi.b   .L1
            move.l  A3,D0
            movem.l (-$10,A6),D6-D7/A3-A4
            unlk    A6
            rts
            dc.b    $86,$6D,$65,$6D,$73,$65,$74
            ds.b    13
