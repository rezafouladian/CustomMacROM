            include "Include/ROMHeader.s"

            EXPORT  Error1Handler,RdXByte,StartTest1,TMProc,TMRestart,USTPMGRSENDBYTE

            IMPORT  BadDisk_L1,BaseOfROM,BOOTBEEP6,CritErr,EgretInit,ErrorBeep1
            IMPORT  ErrorBeep2,ErrorBeep3,ErrorBeep4,GetHardwareInfo,GI_AllocPermMem,GI_ExecuteTest
            IMPORT  GI_FindSubtest,GI_InitInterface,GI_InstallSubtest,GI_InstallTest,ROMVersion,SendEgretCmd
            IMPORT  GI_AllocTempMem,GI_FindFirstSubtest,GI_FindFirstTest,GI_FindNextSubtest,GI_FindNextTest,GI_FindTest,GI_FreeTempMem,GI_GetLastSubtestID
            IMPORT  GI_GetLastSubtestParams,GI_GetLastSubtestParamsSize,GI_GetLastSubtestResults,GI_GetLastSubtestResultsSize,GI_GetLastTestID,GI_GetLastTestModifier,GI_GetVersion
            IMPORT  SizeMemory,SONIC_BitMarch,SONIC_CAMDMA,SONIC_Loopback,SONIC_Test,StartInit1,StBoot

            SECTION "USTStartTest",CODE,ALIGN[16]

            include "OS/StartMgr/USTSubtests.s"    ; test and subtest tables
            include "OS/StartMgr/USTStartUp.s"     ; startup and hardware setup
            include "OS/StartMgr/USTCritTests.s"   ; critical tests
            include "OS/StartMgr/USTNonCritTsts.s" ; non-critical tests
            include "OS/StartMgr/USTPostProc.s"    ; post-test processing
            include "OS/StartMgr/USTPram.s"        ; PRAM logging
            include "OS/StartMgr/USTTestMgr.s"     ; test manager
            include "OS/StartMgr/USTEnvirons.s"    ; test environment interface

            EVEN
