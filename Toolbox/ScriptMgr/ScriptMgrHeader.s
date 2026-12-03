            include "Include/ROMHeader.s"

            EXPORT  CODEENTRY,PatchStart

            SECTION "ScriptMgrHeader",CODE,ALIGN[16]

CODEENTRY:
VERSIONADDRESS:
            dc.w    $0215
PatchStart:

            EVEN
