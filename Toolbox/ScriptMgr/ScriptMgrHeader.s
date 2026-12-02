            include "Include/ROMHeader.s"

            EXPORT  CODEENTRY,PATCHSTART

            SECTION "ScriptMgrHeader",CODE,ALIGN[16]

CODEENTRY:
VERSIONADDRESS:
            dc.w    $0215
PATCHSTART:

            EVEN
