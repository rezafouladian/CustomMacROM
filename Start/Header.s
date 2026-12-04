            include "Include/ROMHeader.s"

            EXPORT  BadDisk_L1,BaseOfROM,Critical,ROMVersion,StBoot

            IMPORT  CritErr,DispTable,GOOFYDoEject,RomRsrcHead,InitDispatcher,EMT1010,BadTrap,StartSDeclMgr,InitMemVect,SwitchMMU
            IMPORT  StartBoot,EraseMyIcon,InitSys7Toolbox

            SECTION "Header",CODE[$40800000]

BaseOfROM:
            dc.l    0                               ; Checksum
StartPC:
            dc.l    ResetEntry-BaseOfROM
ROMVersion:
            dc.b    $7
            dc.b    $7D
StBoot:
            jmp     StartBoot(PC)
BadDisk:
            jmp     StartBoot(PC)
BadDisk_L1:
            dc.w    $15F1
PatchFlags:
            dc.b    0
            dc.b    0
            dc.l    ForeignOS-BaseOfROM
RomRsrc:
            dc.l    RomRsrcHead-BaseOfROM
Eject:
            jmp     GOOFYDoEject(PC)
DispOff:
            dc.l    DispTable-BaseOfROM
Critical:
            jmp     CritErr(PC)
ResetEntry:
            jmp     StartBoot(PC)
RomLoc:
            dc.b    $0
            dc.b    $0
            dc.l    0,0,0,0                         ; Byte lane checksums
            dc.l    1024*1024                       ; Size of ROM
EraseIconOff:
            dc.l    EraseMyIcon-BaseOfROM
InitSys7ToolboxOff:
            dc.l    InitSys7Toolbox-BaseOfROM
SubVers:
            dc.w    2
ForeignOS:
            dc.l    InitDispatcher-BaseOfROM
            dc.l    EMT1010-BaseOfROM
            dc.l    BadTrap-BaseOfROM
            dc.l    StartSDeclMgr-BaseOfROM
            dc.l    InitMemVect-BaseOfROM
            dc.l    SwitchMMU-BaseOfROM

            EVEN
