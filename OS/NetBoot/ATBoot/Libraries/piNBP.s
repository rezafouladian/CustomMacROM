NBPExtract:
            jsr     RemoveHdlBlks
            lea     ($C,SP),A0
            move.w  #$F3E0,D2
            move.w  (A0)+,D1
            beq.b   .L5
            cmp.w   (A0)+,D1
            bhi.b   .L5
            movea.l (A0),A1
.L1:
            subq.w  #1,D1
            beq.b   .L2
            addq.w  #5,A1
            clr.w   D2
            move.b  (A1),D2
            add.b   (1,A1,D2.w),D2
            add.b   (2,A1,D2.w),D2
            addq.b  #3,D2
            adda.w  D2,A1
            bra.b   .L1
.L2:
            movea.l (4,SP),A0
            move.b  (A1)+,(A0)+
            move.b  (A1)+,(A0)+
            move.b  (A1)+,(A0)+
            move.b  (A1)+,(A0)+
            addq.w  #1,A1
            moveq   #3,D2
            move.l  (8,SP),D0
.L3:
            movea.l D0,A0
            move.b  (A1),D1
.L4:
            move.b  (A1)+,(A0)+
            subq.b  #1,D1
            bcc.b   .L4
            addi.l  #$22,D0
            subq.w  #1,D2
            bne.b   .L3
.L5:
            movea.l (SP)+,A1
            adda.w  #$10,SP
            move.w  D2,(SP)
            jmp     (A1)
