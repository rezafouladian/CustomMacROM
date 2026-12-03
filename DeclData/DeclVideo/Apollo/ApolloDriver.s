sApolloDrvrDir:
            dc.l    sGSCDrvrDir-sApolloDrvrDir        ; sBlock size of the driver
ApolloDrvr:
            dc.w    $4C00                           ; dNeedLock|dStatEnable|dCtlEnable
            dc.w    0,0,0                           ; delay, event mask, menu
            dc.w    ApolloVidOpen-ApolloDrvr
            dc.w    0                               ; no prime
            dc.w    ApolloVidCtl-ApolloDrvr
            dc.w    ApolloVidStatus-ApolloDrvr
            dc.w    ApolloVidClose-ApolloDrvr
            dc.b    27,'.Display_Video_Apple_Apollo'
            dc.w    0                               ; driver version
ApolloVidOpen:
            moveq   #$12,D0
            _ResrvMem sys
            moveq   #$12,D0
            _NewHandle sys,clear
            bne.w   .aDA92
            move.l  A0,($14,A1)
            _HLock
            move.l  (A0),D0
            _StripAddress
            movea.l D0,A3
            move.l  ($2A,A1),(A3)
            moveq   #$10,D0
            _NewPtrSysClear
            bne.b   .aDA8C
            move.l  A0,(4,A3)
            bsr.w   sub_408FDB52
            bne.b   .aDA8C
            suba.w  #$38,SP
            movea.l SP,A0
            move.b  ($28,A1),($31,A0)
            move.b  ($29,A1),($32,A0)
            clr.b   ($33,A0)
            _sRsrcInfo
            bne.b   .aDA88
            move.b  #$80,($32,A0)
            _sFindStruct
            bne.b   .aDA88
            move.b  #2,($32,A0)
            _sGetBlock
            bne.b   .aDA88
            movea.l (A0),A0
            move.w  (6,A0),($C,A3)
            lea     (8,A0),A0
            move.l  A0,(8,A3)
            lea     ($38,SP),SP
            move.w  #$80,($E,A3)
            moveq   #0,D0
.L4:
            rts
.aDA88:
            lea     ($38,SP),SP
.aDA8C:
            movea.l ($14,A1),A0
            _DisposHandle
.aDA92:
            moveq   #-$17,D0
            bra.b   .L4
ApolloVidCtl:
            movem.l A0-A1,-(SP)
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            move.w  ($1A,A0),D0
            cmpi.w  #9,D0
            bhi.b   .L6
            move.w  .L5(PC,D0.w*2),D0
            jmp     .L5(PC,D0.w)
.L5:
            dc.w    .L9-.L5
            dc.w    .L7-.L5
            dc.w    .L10-.L5
            dc.w    .L6-.L5
            dc.w    .L6-.L5
            dc.w    .L11-.L5
            dc.w    .L6-.L5
            dc.w    .L12-.L5
            dc.w    .L6-.L5
            dc.w    .L6-.L5
.L6:
            moveq   #-$11,D0
            bra.b   .L8
.L7:
            moveq   #0,D0
.L8:
            movem.l (SP)+,A0-A1
            bra.w   ApolloVidStatus.L17
.L9:
            move.w  #$80,(A2)
            move.w  #$80,($E,A3)
            clr.w   (6,A2)
            move.l  (A3),(8,A2)
            bsr.w   sub_408FDCC6
            bra.b   .L7
.L10:
            cmpi.w  #$80,(A2)
            bne.b   .L6
            tst.w   (6,A2)
            bne.b   .L6
            move.l  (A3),(8,A2)
            bra.b   .L7
.L11:
            tst.w   (6,A2)
            bne.b   .L6
            bsr.w   sub_408FDCC6
            bra.b   .L7
.L12:
            tst.b   (A2)
            beq.b   .L13
            bsr.b   sub_408FDB20
            bra.b   .L7
.L13:
            bsr.b   sub_408FDB52
            bne.b   .L6
            bra.b   .L7
sub_408FDB20:
            bset    #$E,($10,A3)
            move    SR,-(SP)
            moveq   #7,D0
            and.b   (SP),D0
            subq.b  #2,D0
            bge.b   .L1
            ori     #$200,SR
            andi    #$FAFF,SR
.L1:
            bsr.w   sub_408FDCA8
            movea.l VIA2,A0
            move.b  #$40,($12,A0)
            move    (SP)+,SR
            clr.w   D0
            movea.l (4,A3),A0
            _SIntRemove
            rts
sub_408FDB52:
            bclr    #$E,($10,A3)
            movea.l (4,A3),A0
            lea     sub_408FDCEC,A2
            move.w  #6,(4,A0)
            move.l  A2,(8,A0)
            move.l  A3,($C,A0)
            clr.w   D0
            _SIntInstall
            bne.b   .L1
            movea.l VIA2,A0
            move.b  #$C0,($12,A0)
            cmp.w   D0,D0
.L1:
            rts
ApolloVidClose:
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            bsr.b   sub_408FDB20
            movea.l (4,A3),A0
            _DisposPtr
            movea.l (8,A3),A0
            _DisposPtr
            movea.l ($14,A1),A0
            _DisposHandle
            moveq   #0,D0
            rts
ApolloVidStatus:
            movem.l A0-A1,-(SP)
            movea.l ($1C,A0),A2
            movea.l ($14,A1),A3
            move.l  (A3),D0
            _StripAddress
            movea.l D0,A3
            move.w  ($1A,A0),D0
            cmpi.w  #9,D0
            bhi.b   .L3
            move.w  .L2(PC,D0.w*2),D0
            jmp     .L2(PC,D0.w)
.L2:
            dc.w    .L3-.L2
            dc.w    .L3-.L2
            dc.w    .L6-.L2
            dc.w    .L7-.L2
            dc.w    .L12-.L2
            dc.w    .L13-.L2
            dc.w    .L3-.L2
            dc.w    .L14-.L2
            dc.w    .L3-.L2
            dc.w    .L16-.L2
.L3:
            moveq   #-$12,D0
            bra.b   .L5
.L4:
            moveq   #0,D0
.L5:
            movem.l (SP)+,A0-A1
            bra.w   .L17
.L6:
            move.w  ($E,A3),(A2)
            clr.w   (6,A2)
            move.l  (A3),(8,A2)
            bra.b   .L4
.L7:
            move.l  (A2),D0
            beq.b   .L3
            _StripAddress
            move.l  D4,-(SP)
            move.w  ($C,A3),D3
            move.w  (6,A2),D4
            bmi.b   .L11
            cmp.w   D3,D4
            bhi.b   .L11
            move.w  D4,D2
            movea.l D0,A0
            cmpi.w  #$FFFF,(4,A2)
            beq.b   .L9
            move.w  D4,D1
            add.w   (4,A2),D2
.L8:
            move.w  D2,(0,A0,D1.w*8)
            subq.w  #1,D2
            dbra    D1,.L8
.L9:
            move.w  (A0),D1
            cmp.w   D3,D1
            bhi.b   .L10
            movea.l (8,A3),A1
            lea     (0,A1,D1.w*8),A1
            move.w  (2,A1),(2,A0)
            move.w  (4,A1),(4,A0)
            move.w  (6,A1),(6,A0)
.L10:
            addq.w  #8,A0
            dbra    D4,.L9
            move.l  (SP)+,D4
            bra.b   .L4
.L11:
            move.l  (SP)+,D4
            bra.b   .L3
.L12:
            cmpi.w  #$80,(A2)
            bne.w   .L3
            move.w  #1,(6,A2)
            bra.w   .L4
.L13:
            move.w  (6,A2),D0
            bne.w   .L3
            move.l  (A3),(8,A2)
            bra.w   .L4
.L14:
            btst    #$E,($10,A3)
            beq.b   .L15
            move.b  #1,(A2)
            bra.w   .L4
.L15:
            clr.b   (A2)
            bra.w   .L4
.L16:
            move.b  ($29,A1),(A2)
            bra.w   .L4
.L17:
            btst    #9,(6,A0)
            beq.b   .L18
            rts
.L18:
            move.l  JIODone,-(SP)
            rts
sub_408FDCA8:
            movem.l D0/A0,-(SP)
            movea.l VIA2,A0
            move.b  #$40,(2,A0)
            addq.w  #2,A0
.L1:
            move.b  (A0),D0
            btst    #6,D0
            bne.b   .L1
            movem.l (SP)+,D0/A0
            rts
sub_408FDCC6:
            movem.l D0/D2-D3/A0-A1,-(SP)
            move.l  #$AAAAAAAA,D3
            movea.l (A3),A0
            move.w  #$155,D0
.L1:
            move.w  #$F,D2
.L2:
            move.l  D3,(A0)+
            dbra    D2,.L2
            not.l   D3
            dbra    D0,.L1
            movem.l (SP)+,D0/D2-D3/A0-A1
            rts
sub_408FDCEC:
            movea.l VIA2,A0
            move.b  #$40,(2,A0)
            clr.w   D0
            movea.l ($D28).w,A0
            jsr     (A0)
            moveq   #1,D0
            rts
