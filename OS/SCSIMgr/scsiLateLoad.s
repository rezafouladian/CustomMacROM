            include "Include/ROMHeader.s"

            EXPORT  LateLoad

            SECTION "scsiLateLoad",CODE,ALIGN[16]

LateLoad:
            bsr.b   GetOldDriveList
            move.w  D1,D0
            swap    D0
            move.w  #0,D0
            _WaitForSCSIDevs
            move.b  SCSIDrvrs,D0
            and.b   D1,D0
            cmp.b   D1,D0
            beq.b   .gotThem
            move.w  #$FF,D0
            swap    D0
            move.w  D1,D0
            _WaitForSCSIDevs
.gotThem:
            bsr     GetNewDriveList
            bsr     PutNewDriveList
.end:
            rts
GetOldDriveList:
            moveq.l #0,D1
            lea     (-2,SP),SP
            movea.l SP,A0
            move.l  #$10089,D0
            _ReadXPRam
            move.b  (SP)+,D1
            lsr.b   #2,D1
            lsl.b   #1,D1
            bsr     GetDriveZeroBit
            beq.b   .exit
            bset    #0,D1
.exit:
            rts
PutNewDriveList:
            bsr     GetDriveZeroByte
            btst    #0,D1
            beq.b   .disableZero
.enableZero:
            bset    #6,D2
            bra.b   .L1
.disableZero:
            bclr    #6,D2
.L1:
            bsr     PutDriveZeroByte
            lea     (-2,SP),SP
            movea.l SP,A0
            move.l  #$10089,D0
            _ReadXPRam
            move.b  (SP)+,D0
            and.b   #%11111110,D1
            lsl.b   #1,D1
            and.b   #%00000011,D0
            or.b    D0,D1
            move.b  D1,-(SP)
            movea.l SP,A0
            move.l  #$10089,D0
            _WriteXPRam
            move.b  (SP)+,D1
            rts
GetDriveZeroBit:
GetDriveZeroByte:
            lea     (-2,SP),SP
            movea.l SP,A0
            move.l  #$1008A,D0
            _ReadXPRam
            move.b  (SP)+,D2
            btst    #6,D2
            rts
PutDriveZeroByte:
            move.b  D2,-(SP)
            movea.l SP,A0
            move.l  #$1008A,D0
            _WriteXPRam
            move.w  (SP)+,D2
            rts
GetNewDriveList:
            bsr     FindFixedDrives
            btst    #0,HWCfgFlags                   ; TestFor hwCbPwrMgr
            beq.b   .exit
            subq.l  #2,SP
            movea.l SP,A0
            move.l  #$10003,D0
            _ReadXPRam
            move.b  (SP),D0
            and.b   #$78,D0
            cmp.b   #$48,D0
            beq.b   .continue
            addq.w  #2,SP
            bra.b   .exit
.continue:
            move.b  (SP)+,D0
            and.w   #$7,D0
            moveq.l #0,D3
            bset    D0,D3
            and.b   D3,D1
.exit:
            rts
FindFixedDrives:
            move.b  #0,D1
            movea.l DrvQHdr+qHead,A0
.loop:
            move.b  -3(A0),D0
            and.b   #$F,D0
            cmp.b   #$8,D0
            bne.b   .next
            move.w  (dqRefNum,A0),D0
            not.w   D0
            sub.w   #$20,D0
            blt.b   .next
            cmp.b   #$7,D0
            bgt.b   .next
            bset    D0,D1
.next:
            movea.l (qLink,A0),A0
            move.l  A0,D3
            bne.b   .loop
.exit:
            rts
