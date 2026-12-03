Glue_CompactMem_DRVR_50:
            movea.l (SP)+,A1
            move.l  (SP)+,D0
            _CompactMem
            move.l  D0,(SP)
            nop
Glue_NoErrExit_DRVR_50:
            moveq   #0,D0
Glue_MemErrExit_DRVR_50:
            move.l  A1,-(SP)
.L8:
            move.w  D0,MemErr
            rts
            moveq   #0,D0
            bra.b   .L8
Glue_NewPtr_DRVR_50:
            movea.l (SP)+,A1
            move.l  (SP)+,D0
            _NewPtr
            move.l  A0,(SP)
            jmp     Glue_MemErrExit_DRVR_50
Glue_NewPtrSys_DRVR_50:
            movea.l (SP)+,A1
            move.l  (SP)+,D0
            _NewPtrSys
            move.l  A0,(SP)
            jmp     Glue_MemErrExit_DRVR_50
Glue_NewPtrSysClear_DRVR_50:
            movea.l (SP)+,A1
            move.l  (SP)+,D0
            _NewPtrSysClear
            move.l  A0,(SP)
            jmp     Glue_MemErrExit_DRVR_50
Glue_DisposPtr_DRVR_50:
            movea.l (SP)+,A1
            movea.l (SP)+,A0
            _DisposPtr
            jmp     Glue_MemErrExit_DRVR_50
Glue_GetPtrSize_DRVR_50:
            movea.l (SP)+,A1
            movea.l (SP)+,A0
            _GetPtrSize
            move.l  D0,(SP)
            bpl.b   .L1
            clr.l   (SP)
            jmp     Glue_MemErrExit_DRVR_50
.L1:
            jmp     Glue_NoErrExit_DRVR_50
Glue_BlockMove_DRVR_50:
            move.l  (SP)+,D1
            move.l  (SP)+,D0
            movea.l (SP)+,A1
            movea.l (SP)+,A0
            _BlockMove
            movea.l D1,A1
            jmp     Glue_MemErrExit_DRVR_50
