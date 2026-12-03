ListEl1:                                ; first removable handle (RemoveHdlBlks list)
            ds.b    4
myHndlrTable:                           ; protocol handler table (maxHndlr 4 * entrySize 6)
            ds.b    24
theSocketTable:                         ; socket listener table: maxSkts 12 numbers,
            ds.b    72                  ; 12 flags, 12 handles
saveArea:
            ds.b    6
tmpHandler:
            ds.b    4
myRHALen:
            ds.b    2
tmpHndlrEntry:
            ds.b    2
retAddr:
            ds.b    4
returnAddr:
            ds.b    4
SktQElList:
            ds.b    4
MPPName:
            dc.b    4,'.MPP '
ATPName:
            dc.b    4,'.ATP '
NBPLoadStatus:
            ds.b    1
            ds.b    1                   ; ALIGN 2
tmpEntityName:
            ds.b    99
            ds.b    1                   ; ALIGN 2 (ENDPROC)
RemoveHdlBlocks:
RemoveHdlBlks:
            movem.l A1-A2,-(SP)
            lea     ListEl1,A1
.L1:
            move    SR,-(SP)
            move    #$2600,SR
            movea.l (A1),A0
            movea.l (A0),A2
            move.l  A0,D0
            beq.b   .L2
            move.l  (A2),(A1)
.L2:
            move    (SP)+,SR
            tst.l   D0
            beq.b   .L3
            _DisposHandle
            bra.b   .L1
.L3:
            movem.l (SP)+,A1-A2
            rts
ExitD3:
            move.l  (SP)+,D3
ExitD0:
            move.w  D0,(SP)
            movea.l D2,A1
            jmp     (A1)
UnlockAndLinkHdl:
            move.l  A1,-(SP)
            _HUnlock
            movea.l (A0),A1
            move    SR,-(SP)
            move    #$2600,SR
            move.l  ListEl1,(A1)
            lea     ListEl1,A1
            move.l  A0,(A1)
            move    (SP)+,SR
            movea.l (SP)+,A1
            rts
IsMPPOpen:
            moveq   #0,D1
            move.b  PortBUse,D0
            bmi.b   .L1
            andi.b  #$F,D0
            subq.b  #1,D0
            bne.b   .L1
            moveq   #1,D1
.L1:
            move.b  D1,(4,SP)
            rts
MPPOpen_piMAIN:
            clr.w   -(SP)
            jsr     IsMPPOpen
            clr.w   D0
            tst.b   (SP)+
            bne.b   .L3
            move.b  PortBUse,D1
            bmi.b   .L1
            moveq   #-$61,D0
            bra.b   .L3
.L1:
            move.b  SPConfig,D0
            andi.b  #$F,D0
            subq.b  #1,D0
            ble.b   .L2
            moveq   #-$62,D0
            bra.b   .L3
.L2:
            suba.w  #$32,SP
            movea.l SP,A0
            lea     MPPName,A1
            move.l  A1,($12,A0)
            clr.b   ($1B,A0)
            _Open
            adda.w  #$32,SP
.L3:
            move.w  D0,(4,SP)
            rts
