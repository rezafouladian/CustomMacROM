            include "Include/ROMHeader.s"

            EXPORT  MACEVERSION

            SECTION "SoundMgrVersion",CODE,ALIGN[16]

SNDSOUNDMANAGERVERSION:
            move.l  #$2000000,(4,SP)
            rts
            CNOP    0,16
MACEVERSION:
            move.l  #$2000000,(4,SP)
            rts

            EVEN
