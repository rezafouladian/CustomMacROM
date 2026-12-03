SocketListener:
            moveq   #4,D3
            cmp.w   D3,D1
            bcc.b   .L1
            move.w  D1,D3
.L1:
            lea     saveArea,A5
            move.l  A3,(2,A5)
            move.w  D3,D2
            swap    D2
            move.b  D0,D2
            tst.w   D3
            beq.b   .L2
            jsr     (A4)
            bne.b   .L4
.L2:
            lea     theSocketTable,A3
            moveq   #$B,D3
.L3:
            cmp.b   (0,A3,D3.w),D2
            dbeq    D3,.L3
            bne.b   .L5
            lsl.w   #2,D3
            move.w  D3,(A5)
            movea.l ($18,A3,D3.w),A3
            move.l  A3,D0
            beq.b   .L5
            movea.l (4,A3),A3
            movea.l (A3),A3
            move.w  ($10,A3),D3
            movea.l ($14,A3),A3
            swap    D2
            adda.w  D2,A3
            sub.w   D2,D3
            jsr     (2,A4)
            bne.b   .L4
            bra.b   .L6
.L4:
            rts
.L5:
            moveq   #0,D3
            jmp     (2,A4)
.L6:
            tst.w   D3
            bge.b   .L7
            move.w  #$F3E3,D0
.L7:
            move.l  A2,-(SP)
            lea     saveArea,A1
            lea     theSocketTable,A2
            move.w  (A1),D1
            movea.l ($18,A2,D1.w),A2
            movea.l (4,A2),A0
            movea.l (A0),A0
            move.w  ($10,A0),D1
            sub.w   D3,D1
            move.w  D1,($12,A0)
            movea.l (2,A1),A3
            movea.l ($14,A0),A2
            cmp.w   ($10,A0),D2
            ble.b   .L8
            move.w  ($10,A0),D2
.L8:
            subq.w  #1,D2
            blt.b   .L9
            move.b  (0,A3,D2.w),(0,A2,D2.w)
            bra.b   .L8
.L9:
            movea.l (SP)+,A2
            move.w  D0,(2,A0)
            clr.b   (8,A0)
            move.b  (-1,A3),(9,A0)
            move.b  (-2,A3),($F,A0)
            clr.b   ($18,A0)
            move.b  (1,A2),($19,A0)
            move.w  (A1),D2
            move.w  D2,D1
            lsr.w   #2,D1
            lea     theSocketTable,A1
            cmpi.b  #1,(3,A2)
            bne.b   .L10
            move.b  (2,A2),($E,A0)
            clr.w   ($C,A0)
            movea.l ($18,A1,D2.w),A3
            bra.b   .L11
.L10:
            move.b  (-4,A3),($E,A0)
            move.w  (-7,A3),($C,A0)
            tst.w   (-$B,A3)
            movea.l ($18,A1,D2.w),A3
            beq.b   .L11
            tst.w   D0
            bne.b   .L11
            bsr.w   CalcCheckSum
            beq.b   .L11
            tst.b   (9,A3)
            beq.b   .L14
            move.w  #$F3E1,(2,A0)
.L11:
            movea.l (4,A3),A0
            _HUnlock
            tst.b   (8,A3)
            beq.b   .L12
            move.l  A0,D0
            movea.w #$A,A0
            _PostEvent
            bra.b   .L13
.L12:
            st      ($C,A1,D1.w)
.L13:
            move.l  (A3),($18,A1,D2.w)
            movea.l ($A,A3),A0
            jsr     UnlockAndLinkHdl
.L14:
            rts
CalcCheckSum:
            movem.l D1/A1,-(SP)
            clr.w   D3
            lea     (8,A2),A1
            moveq   #9,D1
            bsr.b   DoChecksum
            movea.l ($14,A0),A1
            move.w  ($12,A0),D1
            bsr.b   DoChecksum
            tst.w   D3
            bne.b   .L1
            subq.w  #1,D3
.L1:
            sub.w   (6,A2),D3
            movem.l (SP)+,D1/A1
            rts
DoChecksum:
            clr.w   D0
            subq.w  #1,D1
.L1:
            move.b  (A1)+,D0
            add.w   D0,D3
            rol.w   #1,D3
            dbra    D1,.L1
            rts
LookUpSkt:
            lea     theSocketTable,A1
            moveq   #$B,D1
.L1:
            cmp.b   (0,A1,D1.w),D3
            dbeq    D1,.L1
            rts
DDPOpenSocket:
            jsr     RemoveHdlBlks
            move.l  (SP)+,D2
            movea.l (SP)+,A1
            move.l  A1,D1
            bne.b   .L1
            lea     SocketListener,A1
            move.l  A1,D1
.L1:
            movea.l (SP)+,A1
            move.l  D3,-(SP)
            move.b  (1,A1),D3
            suba.w  #$32,SP
            movea.l SP,A0
            move.b  D3,($1C,A0)
            move.l  D1,($1E,A0)
            move.w  #$F8,($1A,A0)
            move.w  #$FFF6,($18,A0)
            _Control
            tst.w   D0
            bne.b   .L4
            move.b  ($1C,A0),D3
            move.b  D3,(1,A1)
            lea     SocketListener,A0
            cmpa.l  D1,A0
            bne.b   .L4
            lea     theSocketTable,A1
            move.w  #$B,D1
.L2:
            tst.b   (0,A1,D1.w)
            dbeq    D1,.L2
            bne.b   .L3
            move.b  D3,(0,A1,D1.w)
            clr.b   ($C,A1,D1.w)
            lsl.w   #2,D1
            clr.l   ($18,A1,D1.w)
            bra.b   .L4
.L3:
            move.w  #$FFA5,D0
.L4:
            adda.w  #$32,SP
            jmp     ExitD3
DDPCloseSocket:
            jsr     RemoveHdlBlks
            move.l  (SP)+,D2
            move.w  (SP)+,D0
            move.l  D3,-(SP)
            move.b  D0,D3
            suba.w  #$32,SP
            movea.l SP,A0
            move.b  D3,($1C,A0)
            move.w  #$F7,($1A,A0)
            move.w  #$FFF6,($18,A0)
            _Control
            adda.w  #$32,SP
            tst.b   D0
            bne.b   .L2
            jsr     LookUpSkt
            bne.b   .L2
            clr.b   (0,A1,D1.w)
            clr.b   ($C,A1,D1.w)
            lsl.w   #2,D1
            movea.l ($18,A1,D1.w),A0
            clr.l   ($18,A1,D1.w)
            movea.l A0,A1
.L1:
            move.l  A1,D0
            beq.b   .L2
            movea.l (4,A1),A0
            _HUnlock
            movea.l A1,A0
            _RecoverHandle
            movea.l (A1),A1
            jsr     UnlockAndLinkHdl
            bra.b   .L1
.L2:
            jmp     ExitD3
