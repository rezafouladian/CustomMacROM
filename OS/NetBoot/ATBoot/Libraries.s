            include "Include/ROMHeader.s"

            EXPORT  DDPCloseSocket,DDPOpenSocket,Glue_BlockMove_DRVR_50,Glue_DisposPtr_DRVR_50,Glue_GetPtrSize_DRVR_50,Glue_NewPtr_DRVR_50,ATBOOT_End
            EXPORT  Glue_NewPtrSys_DRVR_50,Glue_NewPtrSysClear_DRVR_50,memset,MPPOpen_piMAIN,NBPExtract,I_MUL4
            EXPORT  I_DIV4,PWriteDDP,PLookupName,BuildDDPwds,NBPSetEntity

            SECTION "ATBoot_Libraries",CODE,ALIGN[2]                ; module of a linked resource: no gap


            include "OS/NetBoot/ATBoot/Libraries/Runtime.s"
            include "OS/NetBoot/ATBoot/Libraries/OSTraps.s"
            include "OS/NetBoot/ATBoot/Libraries/nAppleTalk.s"
            include "OS/NetBoot/ATBoot/Libraries/piMAIN.s"
            include "OS/NetBoot/ATBoot/Libraries/piDDP.s"
            include "OS/NetBoot/ATBoot/Libraries/piNBP.s"
            include "OS/NetBoot/ATBoot/Libraries/StdCLib.s"

ATBOOT_End:
            EVEN
