            include "Include/ROMHeader.s"

            EXPORT  SmgrInitialize

            IMPORT  CODEENTRY,PatchStart,XSCRIPTUTIL,RomanDispTable,utilTable,utilTableBase,A,AppendSymbol,CheckForDigits,CheckForm,CheckPartsIntegrity,Cond,ConvertToString,ExpHandling,ExpMatching,INUNQUOTEDS,IsSubstring,MakeExp,MatchingSubstring,PrintAction,TackOnExp,XFIXSMGRWORLD,XSwapIcon,XSwapKybd,RomanName,RomanPrint,RomanScript

            SECTION "ScriptMgrInit",CODE,ALIGN[16]

SmgrInitialize:
            link.w  A6,#0
            movem.l D0-D7/A0-A4,-(SP)
            movea.l ExpandMem,A4
            tst.w   ROM85
            blt.w   RomanDone
            move.l  #$220,D0
            bsr.w   NewBufPtr_ScriptMgr
            lea     (CODEENTRY.w,PC),A1
            move.w  (A1),(A0)
            move.l  A0,(6,A4)
            move.l  A0,IntlSpec
            movea.l A0,A4
            moveq   #$58,D0
            bsr.w   NewBufPtr_ScriptMgr
            lea     ($38,A0),A1
            move.l  A1,($52,A4)
            move.w  #$FFE4,($56,A4)
            move.w  #$E,($58,A4)
            lea     (utilTableBase.w,PC),A1
            lea     (utilTable.w,PC),A3
            move.w  #$15,D0
.dispTabLoop:
            move.w  (A1)+,D1
            lea     (0,A3,D1.w),A2
            move.l  A2,(A0)+
            dbra    D0,.dispTabLoop
            lea     (PatchStart.w,PC),A3
            lea     SmgrTable,A2
SMgrLoop:
            move.l  (A2)+,D0
            beq.b   BootConf
            lea     (0,A3,D0.w),A0
            swap    D0
            move.l  A0,(0,A4,D0.w)
            bra.b   SMgrLoop
BootConf:
            subq.w  #4,SP
            move.l  #'itlc',-(SP)
            clr.w   -(SP)
            _GetResource
            move.l  (SP),D0
            beq.w   BadError
            movea.l D0,A0
            movea.l (A0),A0
            move.b  (4,A0),D0
            move.b  D0,(6,A4)
            move.b  (5,A0),D0
            move.b  D0,(7,A4)
            move.b  (7,A0),D0
            move.b  D0,($A,A4)
            move.l  (8,A0),D0
            move.l  D0,($18C,A4)
            move.w  (A0),D0
            move.w  D0,($26,A4)
            move.w  #$199,($3A,A4)
            _ReleaseResource
            movea.l ExpandMem,A2
            move.l  ($E,A2),D0
            bne.b   .doneKeyCacheAlloc
            clr.l   -(SP)
            move.l  #'KCHR',-(SP)
            clr.w   -(SP)
            move.w  #$FFFF,ROMMapInsert
            _GetResource
            movea.l (SP)+,A0
            move.l  A0,D4
            beq.w   BadError
            _GetHandleSize
            cmpi.l  #$800,D0
            bge.b   .L2
            move.l  #$800,D0
.L2:
            addi.l  #$200,D0
            move.l  D0,D3
            _NewPtrSysClear
            bne.w   BadError
            move.l  A0,($E,A2)
            movea.l A0,A1
            movea.l D4,A0
            movea.l (A0),A0
            move.l  D3,D0
            _BlockMove
.doneKeyCacheAlloc:
            moveq   #$74,D0
            bsr.w   NewBufPtr_ScriptMgr
            movea.l A0,A2
            move.l  A2,($72,A4)
            move.w  #$101,(A2)
            move.l  #'ZSYS',($28,A2)
            lea     SysResName,A0
            move.l  A0,($2C,A2)
            move.w  #3,($A,A2)
            moveq   #$3C,D0
            bsr.w   NewBufPtr_ScriptMgr
            move.l  A0,($40,A2)
            move.w  #$C,($44,A2)
            move.w  #$28,($46,A2)
            lea     (RomanDispTable.w,PC),A1
            movea.l A1,A4
            move.w  #$E,D0
            move.l  A2,-(SP)
.romanTabLoop:
            move.w  (A1)+,D1
            lea     (0,A4,D1.w),A2
            move.l  A2,(A0)+
            dbra    D0,.romanTabLoop
            movea.l (SP)+,A2
            move.w  #$3FFF,D4
            subq.w  #4,SP
            move.l  #'FOND',-(SP)
            move.w  D4,-(SP)
            _GetResource
            tst.l   (SP)+
            bne.b   .SkipResetFond
            clr.w   D4
.SkipResetFond:
            move.w  D4,(8,A2)
            lea     RomanTable,A1
RomanLoop:
            move.l  (A1)+,D0
            beq.b   RomanDone
            lea     (0,A3,D0.w),A0
            swap    D0
            move.l  A0,(0,A2,D0.w)
            bra.b   RomanLoop
BadError:
            move.w  #$7FFF,D0
            _SysError
RomanDone:
            movem.l (SP)+,D0-D7/A0-A4
            unlk    A6
            rts
NewBufPtr_ScriptMgr:
            _NewPtrSysClear
            beq.b   .L1
            move.w  #$7FFF,D0
            _SysError
.L1:
            rts
            CNOP    0,16
SmgrTable:
            dc.w    $0016,PrintAction-PatchStart
            dc.w    $01C0,AppendSymbol-PatchStart
            dc.w    $01C4,ConvertToString-PatchStart
            dc.w    $01C8,ExpHandling-PatchStart
            dc.w    $01CC,ExpMatching-PatchStart
            dc.w    $01D0,CheckForDigits-PatchStart
            dc.w    $01D4,MatchingSubstring-PatchStart
            dc.w    $01D8,Cond-PatchStart
            dc.w    $01DC,CheckForm-PatchStart
            dc.w    $01E0,TackOnExp-PatchStart
            dc.w    $01E4,MakeExp-PatchStart
            dc.w    $01E8,CheckPartsIntegrity-PatchStart
            dc.w    $01EC,INUNQUOTEDS-PatchStart
            dc.w    $01F0,IsSubstring-PatchStart
            dc.w    $01F4,XSwapIcon-PatchStart
            dc.w    $01F8,XSwapKybd-PatchStart
            dc.w    $01FC,XFIXSMGRWORLD-PatchStart
            dc.w    0,0,0,0,0,0
PatchTable:                                         ; not used in ROM builds (IF NOT forRom)
            dc.w    $00B5,$0190,XSCRIPTUTIL-PatchStart  ; _ScriptUtil, sVectScriptUtil
            dc.w    0                                   ; single word termination
            CNOP    0,16
RomanTable:
            dc.w    $0020,RomanPrint-PatchStart
            dc.w    $0024,RomanScript-PatchStart
            dc.w    $0030,RomanName-PatchStart
            dc.w    0,0

            EVEN
