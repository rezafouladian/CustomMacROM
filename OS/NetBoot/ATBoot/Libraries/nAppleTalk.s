OpenXPP:
            move.w  ROM85,D0
            bpl.b   .L1
            btst    #5,PortBUse
            beq.b   .L1
            move.w  #$FFD7,D1
            moveq   #0,D0
            bra.b   .L2
.L1:
            suba.w  #$32,SP
            movea.l SP,A0
            lea     XPPName,A1
            move.l  A1,($12,A0)
            clr.b   ($1B,A0)
            _Open
            move.w  ($18,A0),D1
            adda.w  #$32,SP
.L2:
            movea.l (SP)+,A0
            movea.l (SP)+,A1
            move.w  D1,(A1)
            move.w  D0,(SP)
            jmp     (A0)
PAttachPH:
            move.w  #$F5,D0
            bra.w   MPPCtlCall
PDetachPH:
            move.w  #$F4,D0
            bra.w   MPPCtlCall
PWriteLAP:
            move.w  #$F3,D0
            bra.w   MPPCtlCall
POpenSkt:
            move.w  #$F8,D0
            bra.w   MPPCtlCall
PCloseSkt:
            move.w  #$F7,D0
            bra.w   MPPCtlCall
PWriteDDP:
            move.w  #$F6,D0
            bra.w   MPPCtlCall
PRegisterName:
            move.w  #$FD,D0
            bra.w   MPPCtlCall
PLookupName:
            move.w  #$FB,D0
            bra.w   MPPCtlCall
PConfirmName:
            move.w  #$FA,D0
            bra.w   MPPCtlCall
PRemoveName:
            move.w  #$FC,D0
            bra.w   MPPCtlCall
PSetSelfSend:
            move.w  #$100,D0
            bra.w   MPPCtlCall
PKillNBP:
            move.w  #$FE,D0
            bra.b   MPPCtlCall
POpenATPSkt:
            move.w  #$FE,D0
            bra.w   ATPCtlCall
PCloseATPSkt:
            move.w  #$FA,D0
            bra.b   ATPCtlCall
PSendRequest:
            move.w  #$FF,D0
            bra.b   ATPCtlCall
PGetRequest:
            move.w  #$FD,D0
            bra.b   ATPCtlCall
PSendResponse:
            move.w  #$FC,D0
            bra.b   ATPCtlCall
PAddResponse:
            move.w  #$FB,D0
            bra.b   ATPCtlCall
PRelTCB:
            move.w  #$100,D0
            bra.b   ATPCtlCall
PRelRspCB:
            move.w  #$F9,D0
            bra.b   ATPCtlCall
PNSendRequest:
            move.w  #$F8,D0
            bra.b   ATPCtlCall
PKillSendReq:
            move.w  #$102,D0
            bra.b   ATPCtlCall
PKillGetReq:
            move.w  #$101,D0
            bra.b   ATPCtlCall
ASPOpenSession:
            move.w  #$FF,D0
            bra.b   CtlCall
ASPCloseSession:
            move.w  #$FE,D0
            bra.b   CtlCall
ASPAbortOS:
            move.w  #$F8,D0
            bra.b   CtlCall
ASPGetParms:
            move.w  #$F9,D0
            bra.b   CtlCall
ASPCloseAll:
            move.w  #$F7,D0
            bra.b   CtlCall
ASPUserWrite:
            move.w  #$FC,D0
            bra.b   CtlCall
ASPUserCommand:
            move.w  #$FD,D0
            bra.b   CtlCall
ASPGetStatus:
            move.w  #$FB,D0
            bra.b   CtlCall
AFPCommand:
            move.w  #$FA,D0
            bra.b   CtlCall
MPPCtlCall:
            movea.l (6,SP),A0
            move.w  #$FFF6,($18,A0)
            bra.b   CtlCall
ATPCtlCall:
            movea.l (6,SP),A0
            move.w  #$FFF5,($18,A0)
CtlCall:
            movea.l (SP)+,A1
            move.b  (SP)+,D1
            movea.l (SP)+,A0
            move.w  D0,($1A,A0)
            tst.b   D1
            bne.b   .L2
            _Control
            bra.b   .L3
.L2:
            _Control async
.L3:
            move.w  D0,(SP)
            jmp     (A1)
XPPName:
            dc.b    4,'.XPP'
            dc.b    $00
BuildDDPwds:
            movem.l D1-D2/A0-A2,-(SP)
            movem.l ($18,SP),D1-D2/A0-A2
            pea     (1,A1)
            move.l  (SP)+,(2,A2)
            move.l  A0,(8,A2)
            clr.w   ($C,A2)
            swap    D2
            move.w  D2,(8,A1)
            swap    D2
            move.b  D2,($E,A1)
            asr.w   #8,D2
            move.b  D2,($C,A1)
            move.b  D1,($10,A1)
            swap    D1
            move.w  D1,(6,A2)
            movem.l (SP)+,D1-D2/A0-A2
            move.l  (SP),($14,SP)
            adda.w  #$14,SP
            rts
NBPSetEntity:
            movem.l D0/A0-A1,-(SP)
            moveq   #$1C,D0
            bsr.b   MoveAstring
            move.w  #$18,D0
            bsr.b   MoveAstring
            move.w  #$14,D0
            bsr.b   MoveAstring
            movem.l (SP)+,D0/A0-A1
            move.l  (SP),($10,SP)
            adda.w  #$10,SP
            rts
MoveAstring:
            movea.l (0,SP,D0.w),A0
            moveq   #0,D0
            move.b  (A0),D0
            addq.l  #1,D0
            movea.l ($20,SP),A1
            add.l   D0,($20,SP)
            _BlockMove
            rts
