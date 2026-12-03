            include "Include/ROMHeader.s"

            EXPORT  DispTable

            IMPORT  __NMINSTALL,__NMREMOVE,ACTIVATEPALETTE,ADBOp,ADBReInit,AddComp
            IMPORT  AddDrive,AddPt,AddReference,AddResMenu,AddResource,AddSearch
            IMPORT  Alert,AllocCursor,ALLOCRUNBUF,AngleFromSlope,AnimateEntry,AnimatePalette
            IMPORT  AppendMenu,AttachVBL,BackColor,BackPat,BackPixPat,bAddOver
            IMPORT  bAddPin,BARITH16SETUP,bArith16Tab,BARITH32SETUP,bArith32Tab,BaseOfROM
            IMPORT  bAvg,bcEnd0,bcEnd1,bcEnd3,bcMain0,bcMain1
            IMPORT  bcMain3,BeginUpdate,bEND0,bEND1,bEND10,bEND11
            IMPORT  bEND2,bEND3,bEND9,bHilite,bHiliteTab,BitAnd
            IMPORT  BITBLT,BitClr,BITMAPRGN,BitNot,BitOr,BitsDevLoop
            IMPORT  BitSet,BitShift,BitsToMap,BitsToPix,BitTst,BitXOr
            IMPORT  bLeft0,BLITCASE,BlockMove68020,bLONG8,bMAIN0,bMAIN1
            IMPORT  bMAIN11,bMAIN2,bMAIN3,bMAIN9,bMax,bMin
            IMPORT  BringToFront,bSetup0,bSETUP10,bSETUP8,bSloHilite,bSubOver
            IMPORT  bSubPin,bTransparent,Button,bXEND10,bXEND11,bXEND9
            IMPORT  bXLONG8,bXMAIN10,bXMAIN11,bXMAIN8,bXMAIN9,CacheTrap
            IMPORT  CALCCMASK,CalcMask,CalcMenuSize,CalcVis,CALCVISBEHIND,CautionAlert
            IMPORT  Chain,ChangedResource,CharExtra,CharWidth,CheckItem,CheckPic
            IMPORT  CheckUpdate,ClearMenuBar,ClipAbove,ClipRect,ClkNoMem,Close
            IMPORT  CloseCPort,CloseDeskAcc,CloseDialog,ClosePicture,ClosePoly,CloseResFile
            IMPORT  CloseRgn,CloseWindow,CmpString,Color2Index,ColorBit,ColorMap
            IMPORT  COLORTHING2INDEX,CompactMem,Control,CopyBits,CopyHandle,CopyMask
            IMPORT  CopyPalette,CopyPixMap,CopyPixPat,CopyRgn,CouldAlert,CouldDialog
            IMPORT  Count1Resources,Count1Types,CountMItems,CountResources,CountTypes,CreateResFile
            IMPORT  CTab2Palette,CullPoints,CurResFile,Date2Secs,DebugUtil,Delay
            IMPORT  DelComp,DeleteMenu,DelMCEntries,DelMenuItem,DelSearch,DeltaPoint
            IMPORT  DequeueTrap,DeskMgr,DetachResource,DialogSelect,DiffRgn,DisableItem
            IMPORT  DispMCInfo,DisposCCursor,DisposCIcon,DisposCTable,DisposDialog,DisposeControl
            IMPORT  DisposeMenu,DisposePalette,DisposePtr,DisposeRgn,DisposeTempBuffer,DisposeWindow
            IMPORT  DisposGDevice,DisposPixMap,DoEject,DoLine,DoVBLTask,DPutPicByte
            IMPORT  DPutPicOp,DragControl,DragGrayRgn,DragTheRgn,DragWindow,DrawArc
            IMPORT  DrawChar,DrawControls,DrawDialog,DrawGrowIcon,DrawLine,DrawMenuBar
            IMPORT  DrawNew,DrawOneControl,DrawPicture,DrawSlab,DrawString,DrawText2
            IMPORT  DrvrInstall,DrvrRemove,DsposeHandle,DTCore,EgretDispatch,Eject_2
            IMPORT  EmptyHandle,EmptyRect,EmptyRgn,EnableItem,EndUpdate,EqualPt
            IMPORT  EqualRect,EqualRgn,EraseArc,EraseOval,ErasePoly,EraseRect
            IMPORT  EraseRgn,EraseRoundRect,ErrorSound,EventAvail,Events,ExitToShell
            IMPORT  EXTBL,FASTLINE,FASTSLABMODE,FASTSLANT,FileAlloc,FileCreate
            IMPORT  FileDelete,FillArc,FillCArc,FillCOval,FillCPoly,FillCRect
            IMPORT  FillCRgn,FillCRoundRect,FillOval,FillPoly,FillRect,FillRgn
            IMPORT  FillRoundRect,FindControl,FindDItem,FindWindow,FInitQueue,Fix2Frac
            IMPORT  Fix2Long,Fix2X,FixATan2,FixDiv,FixMul,FixRatio
            IMPORT  FixRound,FlashMenuBar,FlushEvents,FlushFile,FlushVol,FMSwapFont
            IMPORT  FontManager,FontMetrics,ForeColor,Frac2Fix,Frac2X,FracCos
            IMPORT  FracDiv,FracMul,FracSin,FracSqrt,FrameArc,FrameOval
            IMPORT  FramePoly,FrameRect,FrameRgn,FrameRoundRect,FreeAlert,FreeDialog
            IMPORT  FreeMem,FrontWindow,GestaltTrap_,Get1IndResource,Get1IndType,Get1NamedResource
            IMPORT  Get1Resource,GetADBInfo,GetAppParms,GetAuxCtl,GetAuxWin,GetBackColor
            IMPORT  GETCCURSOR,GetCIcon,GetClip,GetCPixel,GetCRefCon,GETCTABLE
            IMPORT  GetCTitle,GetCtlAction,GetCtlMax,GetCtlMin,GetCtlValue,GETCTSEED
            IMPORT  GetCursor,GetCVariant,GetCWMgrPort,GetDefaultStartup,GetDeviceList,GetDItem
            IMPORT  GetEntryColor,GetEntryUsage,GetEOF,GetFileInfo,GetFNum,GetFontInfo
            IMPORT  GetFontName,GetForeColor,GetFPos,GetGDevice,GetHandleSize,GetIcon
            IMPORT  GetIndADB,GetIndResource,GetIndType,GetItem,GETITEMCMD,GetItemIcon
            IMPORT  GetItemMark,GetItemStyle,GetIText,GetKeys,GetMainDevice,GetMaskTab
            IMPORT  GetMaxDevice,GetMCEntry,GetMCInfo,GetMenu,GetMenuBar,GetMHandle
            IMPORT  GetMouse,GetNamedResource,GetNewControl,GetNewCWindow,GetNewDialog,GetNewMBar
            IMPORT  GetNewPalette,GetNewWindow,GetNextDevice,GetNextEvent,GetOSDefault,GetOSEvent
            IMPORT  GetPalette,GetPattern,GetPen,GetPenState,GetPicture,GetPixel
            IMPORT  GETPIXPAT,GetPort,GetPtrSize,GetResAttrs,GetResFileAttrs,GetResInfo
            IMPORT  GetResource,GetScrap,GetSeek,GetString,GetSubTable,GetTrapAddress
            IMPORT  GetVideoDefault,GetVol,GetVolInfo,GetWindowPic,GetWMgrPort,GetWRefCon
            IMPORT  GetWTitle,GetWVariant,GetZone,GlobalToLocal,GoToSleep,GrafDevice
            IMPORT  GrowWindow,gsExpTbl,gsRunTbl,gsSeekTbl,HandAndHand,HandleZone
            IMPORT  HandToHand,HGetFlags,HideControl,HideCursor,HideDItem,HidePen
            IMPORT  HideWindow,HiliteColor,HiliteControl,HiliteMenu,HiliteWindow,HiWord
            IMPORT  HLock,HNoPurge,HNoRSRC,HomeResFile,HPurge,HRSRC
            IMPORT  HSetFlags,HUnlock,HWPRIV,Index2Color,InfoScrap,InitAllPacks
            IMPORT  InitApplZone,InitCPort,InitCursor,InitDialogs,InitEvents,InitFS
            IMPORT  InitGDevice,InitGraf,InitMenus,InitPalettes,InitPort,InitProcMenu
            IMPORT  InitResources,InitRgn,InitUtil,InitWindows,InitZone,InsertMenu
            IMPORT  InsetRect,InsetRgn,InsMenuItem,InsrtResMenu,InstallRDrivers,InsTime
            IMPORT  InternalWait,InvalRect,InvalRgn,InvertArc,InvertColor,InvertOval
            IMPORT  InvertPoly,InvertRect,InvertRgn,InvertRoundRect,IOPMGR,IOPMOVEDATA
            IMPORT  IOPMsgRequest,IsDialogEvent,ITabMatch,JACKSONPOLLOCK,KBDMngr,KeyTrans
            IMPORT  KillControls,KillIO,KillPicture,KillPoly,Launch,Line
            IMPORT  LineTo,Loader,LoadResource,LoadScrap,LocalToGlobal,Long2Fix
            IMPORT  LongMul,LoWord,LWRSTRING,MAKEGRAYITAB,MakeITable,MAKERGBPAT
            IMPORT  MAKESCALETBL,MapPoly,MapPt,MapRect,MapRgn,MaxApplZone
            IMPORT  MaxBlock,MaxMem,MaxSizeRsrc,MeasureText,MEMORYDISPATCH,MenuChoice
            IMPORT  MenuKey,MenuSelect,MethodDispatch,ModalDialog,MoreMasters,MountVol
            IMPORT  Move_,MoveControl,MoveHHi,MovePortTo,MoveTo,MoveWindow
            IMPORT  Munger,NewCDialog,NewControl,NewCWindow,NewDialog,NewEmptyHandle
            IMPORT  NewGDevice,NewMenu,NewPalette,NewPixMap,NewPixPat,NewPtr
            IMPORT  NewRgn,NewString,NewTempBuffer,NEWTEMPHANDLE,NewWindow,NoteAlert
            IMPORT  NwHandle,ObscureCursor,Offline,OffsetPoly,OffsetRect,OffsetRgn
            IMPORT  OLDPATTONEW,OPCOLOR,Open,OpenCPicture,OpenCPort,OpenDeskAcc
            IMPORT  OpenPicture,OpenPoly,OpenPort,OpenResFile,OpenRF,OpenRFPerm
            IMPORT  OpenRgn,OSEventAvail,Pack0,Pack1,Pack10,Pack11
            IMPORT  Pack12,Pack13,Pack14,Pack15,Pack2,Pack3
            IMPORT  Pack4,Pack5,Pack6,Pack7,Pack8,Pack9
            IMPORT  PackBits,PackDispatcher,PackRgn,PaintArc,PaintBehind,PaintOne
            IMPORT  PaintOval,PaintPoly,PaintRect,PaintRgn,PaintRoundRect,Palette2CTab
            IMPORT  ParamText,PATCONVERT,PATDITHER,PATEXPAND,PATEXTBL,PenMode
            IMPORT  PenNormal,PenPat,PenPixPat,PenSize,PicComment,PicItem1
            IMPORT  PINIT,PinRect,PlotCIcon,PlotIcon,PmBackColor,PmForeColor
            IMPORT  PMgrDispatch,PmgrOp,PopUpMenuSelect,PortSize,PortToMap,PowerDispatch
            IMPORT  PowerOff,PrGlue,PrimeTime,ProtectEntry,Pt2Rect,PtInRect
            IMPORT  PtInRgn,PtrAndHand,PtrToHand,PtrToXHand,PtrZone,PtToAngle
            IMPORT  PurgeMem,PurgeSpace,PUSHVERB,PutIcon,PutLine,PutOval
            IMPORT  PutRgn,PutScrap,QDError,QDEXTDISPATCHER,QStuff,rAddOver
            IMPORT  rAddPin,Random,rArith16Tab,RARITH32TAB,rAvg,rcMask0
            IMPORT  rcMask1,rcMask3,Read,ReadDateTime,ReadParam,ReadXPRam
            IMPORT  RealColor,RealFont,ReAllocHandle,RecoverHandle,RectInRgn,RectRgn
            IMPORT  ReleaseResource,RelStringTrap,ReName,ResError,ReserveEntry,ResrvMem
            IMPORT  RestoreEntries,RGBBackColor,RGBForeColor,RGETRESOURCE,RgnBlt,RgnOp
            IMPORT  rHilite,RHILITETAB,rMASK0,rMASK1,rMASK10,rMASK11
            IMPORT  rMASK2,rMASK3,rMASK8,rMASK9,rMax,rMin
            IMPORT  RmveReference,RmveResource,RSECT,rslowHilite,RSRCMAPENTRY,RsrcZoneInit
            IMPORT  RstFilLock,rSubOver,rSubPin,rTransparent,rXMASK10,rXMASK11
            IMPORT  rXMASK8,rXMASK9,SaveEntries,SaveOld,scaleBlt,SCALEINDEXEDTOINDEXED
            IMPORT  ScalePt,SCDIRTAB1,SCDIRTAB16,SCDIRTAB2,SCDIRTAB32,SCDIRTAB4
            IMPORT  SCDIRTAB8,SCINDTAB1,SCINDTAB16,SCINDTAB2,SCINDTAB32,SCINDTAB4
            IMPORT  SCINDTAB8,ScrnBitMap,ScrollRect,SCSIMgr,SectRect,SectRgn
            IMPORT  SEEDCFILL,SeedFill,SeekRgn,SelectWindow,SelIText,SendBehind
            IMPORT  SetADBInfo,SetApplBase,SetApplLimit,SetCCursor,SetClientID,SetClip
            IMPORT  SetCPixel,SETCPORTPIX,SetCRefCon,SetCTitle,SetCtlAction,SetCtlColor
            IMPORT  SetCtlMax,SetCtlMin,SetCtlValue,SetCursor,SetDateTimeTrap,SetDefaultStartup
            IMPORT  SetDeskCPat,SetDeviceAttribute,SetDItem,SetEmptyRgn,SetEntries,SetEntryColor
            IMPORT  SetEntryUsage,SetEOF,SetFileInfo,SetFilLock,SetFillPat,SetFilType
            IMPORT  SetFontLock,SetFPos,SetFractEnable,SetFScaleDisable,SetGDevice,SetGrowZone
            IMPORT  SetHandleSize,SetItem,SETITEMCMD,SetItemIcon,SetItemMark,SetItemStyle
            IMPORT  SetIText,SetMCEntries,SetMCInfo,SetMenuBar,SetMenuFlash,SetOrigin
            IMPORT  SetOSDefault,SetPalette,SetPenState,SetPort,SetPortBits,SetPt
            IMPORT  SetPtrSize,SetRect,SetRectRgn,SetResAttrs,SetResFileAttrs,SetResInfo
            IMPORT  SetResLoad,SetResPurge,SetStdCProcs,SetStdProcs,SetString,SetTrapAddress
            IMPORT  SETUPSTRETCH,SetVideoDefault,SetVol,SetWinColor,SetWindowPic,SetWRefCon
            IMPORT  SetWTitle,SetZone,SexyDate,ShieldCursor,ShowControl,ShowCursor
            IMPORT  ShowDItem,ShowHide,ShowPen,ShowWindow,ShutDownDisp,SIntInstall
            IMPORT  SIntRemove,SizeControl,SizeResource,SizeWindow,SLABMODE,SLADDOVER
            IMPORT  SLADDPIN,SLARITH16TAB,SLARITH32TAB,SLAVG,SLHILITE,SLMASK10
            IMPORT  SLMASK11,SLMASK8,SLMASK9,SLMAX,SLMIN,SlopeFromAngle
            IMPORT  SlotManager,SlotVInstall,SlotVRemove,SLSUBOVER,SLSUBPIN,SLTRANSPARENT
            IMPORT  SLXMASK10,SLXMASK11,SLXMASK8,SLXMASK9,SndAddModifier,SndAppDead
            IMPORT  SndControl,SndDisposeChannel,SndDoCommand,SndDoImmediate,SndNewChannel,SndPlay
            IMPORT  SortPoints,SpaceExtra,StackSpace,stAddOver,stAddPin,STARITH16TAB
            IMPORT  STARITH32TAB,Status,stAvg,STCOLORTAB,StdArc,StdBits
            IMPORT  StdComment,STDDEVLOOP,StdGetPic,StdLine,StdOpcodeProc,StdOval
            IMPORT  StdPoly,StdPutPic,StdRect,StdRgn,StdRRect,StdText
            IMPORT  StdTxMeas,STGRAYTAB,stHilite,StillDown,stMASK0,stMASK1
            IMPORT  stMASK2,stMASK3,stMax,stMin,STNOSTACK,StopAlert
            IMPORT  StretchBits,StringWidth,StripAddress,STSCANLOOP,STSEARCHTAB,stSubOver
            IMPORT  stSubPin,stTransparent,StuffHex,SubPt,SYSENVIRONS,SystemBeep
            IMPORT  SystemClick,SystemEdit,SystemError,SystemMenu,SystemTask,SYSUTIL
            IMPORT  TEActivate,TEAutoView,TECalText,TEClick,TECopy,TECut
            IMPORT  TEDeactivate,TEDelete,TEDispatch,TEDispose,TEGetOffset,TEGetText
            IMPORT  TEIdle,TEInit,TEInsert,TEKey,TENew,TEPaste
            IMPORT  TEPinScroll,TEScroll,TESelView,TESetJust,TESetSelect,TESetText
            IMPORT  TestControl,TestDeviceAttribute,TESTYLNEW,TEUpdate,TextBox,TextFace
            IMPORT  TextFont,TextMode,TextSize,TextWidth,TickCount,TimeMgr
            IMPORT  TMProc,TrackBox,TrackControl,TrackGoAway,Translate24To32,TrimRect
            IMPORT  TurboFS,UnionRect,UnionRgn,Unique1ID,UniqueID,UnloadScrap
            IMPORT  UnloadSeg,UnmountVol,UnpackBits,UpdatePixMap,UpdateResFile,UpdtControls
            IMPORT  UpdtDialog,uprstring,UseResFile,vAdjEOF,ValidRect,ValidRgn
            IMPORT  vAllocNode,VBASICIO,VBLCore,vBlkAlloc,VBLKDEALLOC,vBMChk
            IMPORT  vBTClose,vBTDelete,VBTFLUSH,vBTGetRecord,VBTINSERT,VBTOPEN
            IMPORT  vBTSearch,vBTUpdate,vCacheFlush,vCacheRdIP,vCacheWrIP,vChar2Pixel
            IMPORT  vCheckLoad,vCheckRemount,vCkExtFS,vCmpFrm,vCMSetUp,vDeAllocFile
            IMPORT  vDisptch,vDtrmV1,vDtrmV2,vDtrmV3,vExtBTFile,vExtendFile
            IMPORT  vFClose,vFileClose,vFileOpen,vFileRead,vFileWrite,vFindDrive
            IMPORT  vFlushCache,vFlushMDB,vFndFilName,vFreeNode,vGetBlock,vGetNode
            IMPORT  vGoDriver,vIAZInit,vIAZPostInit,vLaunchInit,VLG2PHYS,VLOCCREC
            IMPORT  vMapFBlock,vMarkBlock,VMTCHECK,vNewMap,vPermssnChk,vPixel2Char
            IMPORT  VRDBLOCKS,vReadBM,vRelBlock,vRelNode,VRemove,vRfNCall
            IMPORT  vRMgrStdEntry,VRMGRSTDEXIT,vSegStack,VSETUPTAGS,vSuperLoad,vSyncWait
            IMPORT  vTrashBlocks,vTrashVBlks,vTreeSearch,vTruncateFile,vTstMod,VUPDALTMDB
            IMPORT  vWaitUntil,VWRBLOCKS,vXFSearch,WaitMouseUp,WaitNextEvent,Write
            IMPORT  WriteParam,WriteResource,WriteXPRam,X2Fix,X2Frac,XFINDLINE
            IMPORT  XFINDWORD,XMunger,XorRgn,XorSlab,XSCRIPTUTIL,XTrimMeasure
            IMPORT  ZeroScrap,ZoomWindow

            SECTION "DispTable",CODE,ALIGN[16]

DispTable:
            DispBad                                 ; $A800 _SoundDispatch
            DispAbs SndDisposeChannel               ; $A801 _SndDisposeChannel
            DispAbs SndAddModifier                  ; $A802 _SndAddModifier
            DispAbs SndDoCommand                    ; $A803 _SndDoCommand
            DispAbs SndDoImmediate                  ; $A804 _SndDoImmediate
            DispAbs SndPlay                         ; $A805 _SndPlay
            DispAbs SndControl                      ; $A806 _SndControl
            DispAbs SndNewChannel                   ; $A807 _SndNewChannel
            DispAbs InitProcMenu                    ; $A808 _InitProcMenu
            DispAbs GetCVariant                     ; $A809 _GetCVariant
            DispAbs GetWVariant                     ; $A80A _GetWVariant
            DispAbs PopUpMenuSelect                 ; $A80B _PopUpMenuSelect
            DispAbs RGETRESOURCE                    ; $A80C _RGetResource
            DispAbs Count1Resources                 ; $A80D _Count1Resources
            DispAbs Get1IndResource                 ; $A80E _Get1IxResource
            DispAbs Get1IndType                     ; $A80F _Get1IxType
            DispAbs Unique1ID                       ; $A810 _Unique1ID
            DispAbs TESelView                       ; $A811 _TESelView
            DispAbs TEPinScroll                     ; $A812 _TEPinScroll
            DispAbs TEAutoView                      ; $A813 _TEAutoView
            DispAbs SetFractEnable                  ; $A814 _SetFractEnable
            DispAbs SCSIMgr                         ; $A815 _SCSIDispatch
            DispAbs Pack8                           ; $A816 _Pack8
            DispAbs CopyMask                        ; $A817 _CopyMask
            DispAbs FixATan2                        ; $A818 _FixATan2
            DispAbs XMunger                         ; $A819 _XMunger
            DispBad                                 ; $A81A _HOpenResFile
            DispBad                                 ; $A81B _HCreateResFile
            DispAbs Count1Types                     ; $A81C _Count1Types
            DispBad                                 ; $A81D _InvalMenuBar
            DispBad                                 ; $A81E
            DispAbs Get1Resource                    ; $A81F _Get1Resource
            DispAbs Get1NamedResource               ; $A820 _Get1NamedResource
            DispAbs MaxSizeRsrc                     ; $A821 _MaxSizeRsrc
            DispBad                                 ; $A822 _ResourceDispatch
            DispBad                                 ; $A823 _AliasDispatch
            DispBad                                 ; $A824
            DispBad                                 ; $A825
            DispAbs InsMenuItem                     ; $A826 _InsMenuItem
            DispAbs HideDItem                       ; $A827 _HideDItem
            DispAbs ShowDItem                       ; $A828 _ShowDItem
            DispBad                                 ; $A829 _LayerDispatch
            DispBad                                 ; $A82A _ComponentDispatch
            DispAbs Pack9                           ; $A82B _Pack9
            DispAbs Pack10                          ; $A82C _Pack10
            DispAbs Pack11                          ; $A82D _Pack11
            DispAbs Pack12                          ; $A82E _Pack12
            DispAbs Pack13                          ; $A82F _Pack13
            DispAbs Pack14                          ; $A830 _Pack14
            DispAbs Pack15                          ; $A831 _Pack15
            DispBad                                 ; $A832
            DispAbs ScrnBitMap                      ; $A833 _ScrnBitMap
            DispAbs SetFScaleDisable                ; $A834 _SetFScaleDisable
            DispAbs FontMetrics                     ; $A835 _FontMetrics
            DispAbs GetMaskTab                      ; $A836 _GetMaskTable
            DispAbs MeasureText                     ; $A837 _MeasureText
            DispAbs CalcMask                        ; $A838 _CalcMask
            DispAbs SeedFill                        ; $A839 _SeedFill
            DispAbs ZoomWindow                      ; $A83A _ZoomWindow
            DispAbs TrackBox                        ; $A83B _TrackBox
            DispAbs TEGetOffset                     ; $A83C _TEGetOffset
            DispAbs TEDispatch                      ; $A83D _TEDispatch
            DispAbs TESTYLNEW                       ; $A83E _TEStyleNew
            DispAbs Long2Fix                        ; $A83F _Long2Fix
            DispAbs Fix2Long                        ; $A840 _Fix2Long
            DispAbs Fix2Frac                        ; $A841 _Fix2Frac
            DispAbs Frac2Fix                        ; $A842 _Frac2Fix
            DispAbs Fix2X                           ; $A843 _Fix2X
            DispAbs X2Fix                           ; $A844 _X2Fix
            DispAbs Frac2X                          ; $A845 _Frac2X
            DispAbs X2Frac                          ; $A846 _X2Frac
            DispAbs FracCos                         ; $A847
            DispAbs FracSin                         ; $A848
            DispAbs FracSqrt                        ; $A849
            DispAbs FracMul                         ; $A84A
            DispAbs FracDiv                         ; $A84B
            DispBad                                 ; $A84C _UserDelay
            DispAbs FixDiv                          ; $A84D
            DispAbs GETITEMCMD                      ; $A84E _GetItemCmd
            DispAbs SETITEMCMD                      ; $A84F _SetItemCmd
            DispAbs InitCursor                      ; $A850 _InitCursor
            DispAbs SetCursor                       ; $A851 _SetCursor
            DispAbs HideCursor                      ; $A852 _HideCursor
            DispAbs ShowCursor                      ; $A853 _ShowCursor
            DispBad                                 ; $A854 _FontDispatch
            DispAbs ShieldCursor                    ; $A855 _ShieldCursor
            DispAbs ObscureCursor                   ; $A856 _ObscureCursor
            DispBad                                 ; $A857
            DispAbs BitAnd                          ; $A858 _BitAnd
            DispAbs BitXOr                          ; $A859 _BitXOr
            DispAbs BitNot                          ; $A85A _BitNot
            DispAbs BitOr                           ; $A85B _BitOr
            DispAbs BitShift                        ; $A85C _BitShift
            DispAbs BitTst                          ; $A85D _BitTst
            DispAbs BitSet                          ; $A85E _BitSet
            DispAbs BitClr                          ; $A85F _BitClr
            DispAbs WaitNextEvent                   ; $A860 _WaitNextEvent
            DispAbs Random                          ; $A861 _Random
            DispAbs ForeColor                       ; $A862 _ForeColor
            DispAbs BackColor                       ; $A863 _BackColor
            DispAbs ColorBit                        ; $A864 _ColorBit
            DispAbs GetPixel                        ; $A865 _GetPixel
            DispAbs StuffHex                        ; $A866 _StuffHex
            DispAbs LongMul                         ; $A867 _LongMul
            DispAbs FixMul                          ; $A868 _FixMul
            DispAbs FixRatio                        ; $A869 _FixRatio
            DispAbs HiWord                          ; $A86A _HiWord
            DispAbs LoWord                          ; $A86B _LoWord
            DispAbs FixRound                        ; $A86C _FixRound
            DispAbs InitPort                        ; $A86D _InitPort
            DispAbs InitGraf                        ; $A86E _InitGraf
            DispAbs OpenPort                        ; $A86F _OpenPort
            DispAbs LocalToGlobal                   ; $A870 _LocalToGlobal
            DispAbs GlobalToLocal                   ; $A871 _GlobalToLocal
            DispAbs GrafDevice                      ; $A872 _GrafDevice
            DispAbs SetPort                         ; $A873 _SetPort
            DispAbs GetPort                         ; $A874 _GetPort
            DispAbs SetPortBits                     ; $A875 _SetPBits
            DispAbs PortSize                        ; $A876 _PortSize
            DispAbs MovePortTo                      ; $A877 _MovePortTo
            DispAbs SetOrigin                       ; $A878 _SetOrigin
            DispAbs SetClip                         ; $A879 _SetClip
            DispAbs GetClip                         ; $A87A _GetClip
            DispAbs ClipRect                        ; $A87B _ClipRect
            DispAbs BackPat                         ; $A87C _BackPat
            DispAbs CloseCPort                      ; $A87D _CloseCPort
            DispAbs AddPt                           ; $A87E _AddPt
            DispAbs SubPt                           ; $A87F _SubPt
            DispAbs SetPt                           ; $A880 _SetPt
            DispAbs EqualPt                         ; $A881 _EqualPt
            DispAbs StdText                         ; $A882 _StdText
            DispAbs DrawChar                        ; $A883 _DrawChar
            DispAbs DrawString                      ; $A884 _DrawString
            DispAbs DrawText2                       ; $A885 _DrawText
            DispAbs TextWidth                       ; $A886 _TextWidth
            DispAbs TextFont                        ; $A887 _TextFont
            DispAbs TextFace                        ; $A888 _TextFace
            DispAbs TextMode                        ; $A889 _TextMode
            DispAbs TextSize                        ; $A88A _TextSize
            DispAbs GetFontInfo                     ; $A88B _GetFontInfo
            DispAbs StringWidth                     ; $A88C _StringWidth
            DispAbs CharWidth                       ; $A88D _CharWidth
            DispAbs SpaceExtra                      ; $A88E _SpaceExtra
            DispBad                                 ; $A88F _OSDispatch
            DispAbs StdLine                         ; $A890 _StdLine
            DispAbs LineTo                          ; $A891 _LineTo
            DispAbs Line                            ; $A892 _Line
            DispAbs MoveTo                          ; $A893 _MoveTo
            DispAbs Move_                           ; $A894 _Move
            DispAbs ShutDownDisp                    ; $A895 _ShutDown
            DispAbs HidePen                         ; $A896 _HidePen
            DispAbs ShowPen                         ; $A897 _ShowPen
            DispAbs GetPenState                     ; $A898 _GetPenState
            DispAbs SetPenState                     ; $A899 _SetPenState
            DispAbs GetPen                          ; $A89A _GetPen
            DispAbs PenSize                         ; $A89B _PenSize
            DispAbs PenMode                         ; $A89C _PenMode
            DispAbs PenPat                          ; $A89D _PenPat
            DispAbs PenNormal                       ; $A89E _PenNormal
            DispBad                                 ; $A89F _DisableDogCow
            DispAbs StdRect                         ; $A8A0 _StdRect
            DispAbs FrameRect                       ; $A8A1 _FrameRect
            DispAbs PaintRect                       ; $A8A2 _PaintRect
            DispAbs EraseRect                       ; $A8A3 _EraseRect
            DispAbs InvertRect                      ; $A8A4 _InverRect
            DispAbs FillRect                        ; $A8A5 _FillRect
            DispAbs EqualRect                       ; $A8A6 _EqualRect
            DispAbs SetRect                         ; $A8A7 _SetRect
            DispAbs OffsetRect                      ; $A8A8 _OffsetRect
            DispAbs InsetRect                       ; $A8A9 _InsetRect
            DispAbs SectRect                        ; $A8AA _SectRect
            DispAbs UnionRect                       ; $A8AB _UnionRect
            DispAbs Pt2Rect                         ; $A8AC _Pt2Rect
            DispAbs PtInRect                        ; $A8AD _PtInRect
            DispAbs EmptyRect                       ; $A8AE _EmptyRect
            DispAbs StdRRect                        ; $A8AF _StdRRect
            DispAbs FrameRoundRect                  ; $A8B0 _FrameRoundRect
            DispAbs PaintRoundRect                  ; $A8B1 _PaintRoundRect
            DispAbs EraseRoundRect                  ; $A8B2 _EraseRoundRect
            DispAbs InvertRoundRect                 ; $A8B3 _InverRoundRect
            DispAbs FillRoundRect                   ; $A8B4 _FillRoundRect
            DispAbs XSCRIPTUTIL                     ; $A8B5 _ScriptUtil
            DispAbs StdOval                         ; $A8B6 _StdOval
            DispAbs FrameOval                       ; $A8B7 _FrameOval
            DispAbs PaintOval                       ; $A8B8 _PaintOval
            DispAbs EraseOval                       ; $A8B9 _EraseOval
            DispAbs InvertOval                      ; $A8BA _InvertOval
            DispAbs FillOval                        ; $A8BB _FillOval
            DispAbs SlopeFromAngle                  ; $A8BC _SlopeFromAngle
            DispAbs StdArc                          ; $A8BD _StdArc
            DispAbs FrameArc                        ; $A8BE _FrameArc
            DispAbs PaintArc                        ; $A8BF _PaintArc
            DispAbs EraseArc                        ; $A8C0 _EraseArc
            DispAbs InvertArc                       ; $A8C1 _InvertArc
            DispAbs FillArc                         ; $A8C2 _FillArc
            DispAbs PtToAngle                       ; $A8C3 _PtToAngle
            DispAbs AngleFromSlope                  ; $A8C4 _AngleFromSlope
            DispAbs StdPoly                         ; $A8C5 _StdPoly
            DispAbs FramePoly                       ; $A8C6 _FramePoly
            DispAbs PaintPoly                       ; $A8C7 _PaintPoly
            DispAbs ErasePoly                       ; $A8C8 _ErasePoly
            DispAbs InvertPoly                      ; $A8C9 _InvertPoly
            DispAbs FillPoly                        ; $A8CA _FillPoly
            DispAbs OpenPoly                        ; $A8CB _OpenPoly
            DispAbs ClosePoly                       ; $A8CC _ClosePgon
            DispAbs KillPoly                        ; $A8CD _KillPoly
            DispAbs OffsetPoly                      ; $A8CE _OffsetPoly
            DispAbs PackBits                        ; $A8CF _PackBits
            DispAbs UnpackBits                      ; $A8D0 _UnpackBits
            DispAbs StdRgn                          ; $A8D1 _StdRgn
            DispAbs FrameRgn                        ; $A8D2 _FrameRgn
            DispAbs PaintRgn                        ; $A8D3 _PaintRgn
            DispAbs EraseRgn                        ; $A8D4 _EraseRgn
            DispAbs InvertRgn                       ; $A8D5 _InverRgn
            DispAbs FillRgn                         ; $A8D6 _FillRgn
            DispAbs BITMAPRGN                       ; $A8D7 _BitMapRgn
            DispAbs NewRgn                          ; $A8D8 _NewRgn
            DispAbs DisposeRgn                      ; $A8D9 _DisposRgn
            DispAbs OpenRgn                         ; $A8DA _OpenRgn
            DispAbs CloseRgn                        ; $A8DB _CloseRgn
            DispAbs CopyRgn                         ; $A8DC _CopyRgn
            DispAbs SetEmptyRgn                     ; $A8DD _SetEmptyRgn
            DispAbs SetRectRgn                      ; $A8DE _SetRecRgn
            DispAbs RectRgn                         ; $A8DF _RectRgn
            DispAbs OffsetRgn                       ; $A8E0 _OffsetRgn
            DispAbs InsetRgn                        ; $A8E1 _InsetRgn
            DispAbs EmptyRgn                        ; $A8E2 _EmptyRgn
            DispAbs EqualRgn                        ; $A8E3 _EqualRgn
            DispAbs SectRgn                         ; $A8E4 _SectRgn
            DispAbs UnionRgn                        ; $A8E5 _UnionRgn
            DispAbs DiffRgn                         ; $A8E6 _DiffRgn
            DispAbs XorRgn                          ; $A8E7 _XOrRgn
            DispAbs PtInRgn                         ; $A8E8 _PtInRgn
            DispAbs RectInRgn                       ; $A8E9 _RectInRgn
            DispAbs SetStdProcs                     ; $A8EA _SetStdProcs
            DispAbs StdBits                         ; $A8EB _StdBits
            DispAbs CopyBits                        ; $A8EC _CopyBits
            DispAbs StdTxMeas                       ; $A8ED _StdTxMeas
            DispAbs StdGetPic                       ; $A8EE _StdGetPic
            DispAbs ScrollRect                      ; $A8EF _ScrollRect
            DispAbs StdPutPic                       ; $A8F0 _StdPutPic
            DispAbs StdComment                      ; $A8F1 _StdComment
            DispAbs PicComment                      ; $A8F2 _PicComment
            DispAbs OpenPicture                     ; $A8F3 _OpenPicture
            DispAbs ClosePicture                    ; $A8F4 _ClosePicture
            DispAbs KillPicture                     ; $A8F5 _KillPicture
            DispAbs DrawPicture                     ; $A8F6 _DrawPicture
            DispBad                                 ; $A8F7 _Layout
            DispAbs ScalePt                         ; $A8F8 _ScalePt
            DispAbs MapPt                           ; $A8F9 _MapPt
            DispAbs MapRect                         ; $A8FA _MapRect
            DispAbs MapRgn                          ; $A8FB _MapRgn
            DispAbs MapPoly                         ; $A8FC _MapPoly
            DispAbs PrGlue                          ; $A8FD _PrGlue
            DispAbs FontManager                     ; $A8FE _InitFonts
            DispAbs GetFontName                     ; $A8FF _GetFName
            DispAbs GetFNum                         ; $A900 _GetFNum
            DispAbs FMSwapFont                      ; $A901 _FMSwapFont
            DispAbs RealFont                        ; $A902 _RealFont
            DispAbs SetFontLock                     ; $A903 _SetFontLock
            DispAbs DrawGrowIcon                    ; $A904 _DrawGrowIcon
            DispAbs DragGrayRgn                     ; $A905 _DragGrayRgn
            DispAbs NewString                       ; $A906 _NewString
            DispAbs SetString                       ; $A907 _SetString
            DispAbs ShowHide                        ; $A908 _ShowHide
            DispAbs CalcVis                         ; $A909 _CalcVis
            DispAbs CALCVISBEHIND                   ; $A90A _CalcVBehind
            DispAbs ClipAbove                       ; $A90B _ClipAbove
            DispAbs PaintOne                        ; $A90C _PaintOne
            DispAbs PaintBehind                     ; $A90D _PaintBehind
            DispAbs SaveOld                         ; $A90E _SaveOld
            DispAbs DrawNew                         ; $A90F _DrawNew
            DispAbs GetWMgrPort                     ; $A910 _GetWMgrPort
            DispAbs CheckUpdate                     ; $A911 _CheckUpDate
            DispAbs InitWindows                     ; $A912 _InitWindows
            DispAbs NewWindow                       ; $A913 _NewWindow
            DispAbs DisposeWindow                   ; $A914 _DisposWindow
            DispAbs ShowWindow                      ; $A915 _ShowWindow
            DispAbs HideWindow                      ; $A916 _HideWindow
            DispAbs GetWRefCon                      ; $A917 _GetWRefCon
            DispAbs SetWRefCon                      ; $A918 _SetWRefCon
            DispAbs GetWTitle                       ; $A919 _GetWTitle
            DispAbs SetWTitle                       ; $A91A _SetWTitle
            DispAbs MoveWindow                      ; $A91B _MoveWindow
            DispAbs HiliteWindow                    ; $A91C _HiliteWindow
            DispAbs SizeWindow                      ; $A91D _SizeWindow
            DispAbs TrackGoAway                     ; $A91E _TrackGoAway
            DispAbs SelectWindow                    ; $A91F _SelectWindow
            DispAbs BringToFront                    ; $A920 _BringToFront
            DispAbs SendBehind                      ; $A921 _SendBehind
            DispAbs BeginUpdate                     ; $A922 _BeginUpDate
            DispAbs EndUpdate                       ; $A923 _EndUpDate
            DispAbs FrontWindow                     ; $A924 _FrontWindow
            DispAbs DragWindow                      ; $A925 _DragWindow
            DispAbs DragTheRgn                      ; $A926 _DragTheRgn
            DispAbs InvalRgn                        ; $A927 _InvalRgn
            DispAbs InvalRect                       ; $A928 _InvalRect
            DispAbs ValidRgn                        ; $A929 _ValidRgn
            DispAbs ValidRect                       ; $A92A _ValidRect
            DispAbs GrowWindow                      ; $A92B _GrowWindow
            DispAbs FindWindow                      ; $A92C _FindWindow
            DispAbs CloseWindow                     ; $A92D _CloseWindow
            DispAbs SetWindowPic                    ; $A92E _SetWindowPic
            DispAbs GetWindowPic                    ; $A92F _GetWindowPic
            DispAbs InitMenus                       ; $A930 _InitMenus
            DispAbs NewMenu                         ; $A931 _NewMenu
            DispAbs DisposeMenu                     ; $A932 _DisposMenu
            DispAbs AppendMenu                      ; $A933 _AppendMenu
            DispAbs ClearMenuBar                    ; $A934 _ClearMenuBar
            DispAbs InsertMenu                      ; $A935 _InsertMenu
            DispAbs DeleteMenu                      ; $A936 _DeleteMenu
            DispAbs DrawMenuBar                     ; $A937 _DrawMenuBar
            DispAbs HiliteMenu                      ; $A938 _HiliteMenu
            DispAbs EnableItem                      ; $A939 _EnableItem
            DispAbs DisableItem                     ; $A93A _DisableItem
            DispAbs GetMenuBar                      ; $A93B _GetMenuBar
            DispAbs SetMenuBar                      ; $A93C _SetMenuBar
            DispAbs MenuSelect                      ; $A93D _MenuSelect
            DispAbs MenuKey                         ; $A93E _MenuKey
            DispAbs GetItemIcon                     ; $A93F _GetItmIcon
            DispAbs SetItemIcon                     ; $A940 _SetItmIcon
            DispAbs GetItemStyle                    ; $A941 _GetItmStyle
            DispAbs SetItemStyle                    ; $A942 _SetItmStyle
            DispAbs GetItemMark                     ; $A943 _GetItmMark
            DispAbs SetItemMark                     ; $A944 _SetItmMark
            DispAbs CheckItem                       ; $A945 _CheckItem
            DispAbs GetItem                         ; $A946 _GetItem
            DispAbs SetItem                         ; $A947 _SetItem
            DispAbs CalcMenuSize                    ; $A948 _CalcMenuSize
            DispAbs GetMHandle                      ; $A949 _GetMHandle
            DispAbs SetMenuFlash                    ; $A94A _SetMFlash
            DispAbs PlotIcon                        ; $A94B _PlotIcon
            DispAbs FlashMenuBar                    ; $A94C _FlashMenuBar
            DispAbs AddResMenu                      ; $A94D _AddResMenu
            DispAbs PinRect                         ; $A94E _PinRect
            DispAbs DeltaPoint                      ; $A94F _DeltaPoint
            DispAbs CountMItems                     ; $A950 _CountMItems
            DispAbs InsrtResMenu                    ; $A951 _InsertResMenu
            DispAbs DelMenuItem                     ; $A952 _DelMenuItem
            DispAbs UpdtControls                    ; $A953 _UpdtControl
            DispAbs NewControl                      ; $A954 _NewControl
            DispAbs DisposeControl                  ; $A955 _DisposControl
            DispAbs KillControls                    ; $A956 _KillControls
            DispAbs ShowControl                     ; $A957 _ShowControl
            DispAbs HideControl                     ; $A958 _HideControl
            DispAbs MoveControl                     ; $A959 _MoveControl
            DispAbs GetCRefCon                      ; $A95A _GetCRefCon
            DispAbs SetCRefCon                      ; $A95B _SetCRefCon
            DispAbs SizeControl                     ; $A95C _SizeControl
            DispAbs HiliteControl                   ; $A95D _HiliteControl
            DispAbs GetCTitle                       ; $A95E _GetCTitle
            DispAbs SetCTitle                       ; $A95F _SetCTitle
            DispAbs GetCtlValue                     ; $A960 _GetCtlValue
            DispAbs GetCtlMin                       ; $A961 _GetMinCtl
            DispAbs GetCtlMax                       ; $A962 _GetMaxCtl
            DispAbs SetCtlValue                     ; $A963 _SetCtlValue
            DispAbs SetCtlMin                       ; $A964 _SetMinCtl
            DispAbs SetCtlMax                       ; $A965 _SetMaxCtl
            DispAbs TestControl                     ; $A966 _TestControl
            DispAbs DragControl                     ; $A967 _DragControl
            DispAbs TrackControl                    ; $A968 _TrackControl
            DispAbs DrawControls                    ; $A969 _DrawControls
            DispAbs GetCtlAction                    ; $A96A _GetCtlAction
            DispAbs SetCtlAction                    ; $A96B _SetCtlAction
            DispAbs FindControl                     ; $A96C _FindControl
            DispAbs DrawOneControl                  ; $A96D _Draw1Control
            DispAbs DequeueTrap                     ; $A96E _Dequeue
            DispAbs QStuff                          ; $A96F _Enqueue
            DispAbs GetNextEvent                    ; $A970 _GetNextEvent
            DispAbs EventAvail                      ; $A971 _EventAvail
            DispAbs GetMouse                        ; $A972 _GetMouse
            DispAbs StillDown                       ; $A973 _StillDown
            DispAbs Button                          ; $A974 _Button
            DispAbs TickCount                       ; $A975 _TickCount
            DispAbs GetKeys                         ; $A976 _GetKeys
            DispAbs WaitMouseUp                     ; $A977 _WaitMouseUp
            DispAbs UpdtDialog                      ; $A978 _UpdtDialog
            DispAbs CouldDialog                     ; $A979 _CouldDialog
            DispAbs FreeDialog                      ; $A97A _FreeDialog
            DispAbs InitDialogs                     ; $A97B _InitDialogs
            DispAbs GetNewDialog                    ; $A97C _GetNewDialog
            DispAbs NewDialog                       ; $A97D _NewDialog
            DispAbs SelIText                        ; $A97E _SelIText
            DispAbs IsDialogEvent                   ; $A97F _IsDialogEvent
            DispAbs DialogSelect                    ; $A980 _DialogSelect
            DispAbs DrawDialog                      ; $A981 _DrawDialog
            DispAbs CloseDialog                     ; $A982 _CloseDialog
            DispAbs DisposDialog                    ; $A983 _DisposDialog
            DispAbs FindDItem                       ; $A984 _FindDItem
            DispAbs Alert                           ; $A985 _Alert
            DispAbs StopAlert                       ; $A986 _StopAlert
            DispAbs NoteAlert                       ; $A987 _NoteAlert
            DispAbs CautionAlert                    ; $A988 _CautionAlert
            DispAbs CouldAlert                      ; $A989 _CouldAlert
            DispAbs FreeAlert                       ; $A98A _FreeAlert
            DispAbs ParamText                       ; $A98B _ParamText
            DispAbs ErrorSound                      ; $A98C _ErrorSound
            DispAbs GetDItem                        ; $A98D _GetDItem
            DispAbs SetDItem                        ; $A98E _SetDItem
            DispAbs SetIText                        ; $A98F _SetIText
            DispAbs GetIText                        ; $A990 _GetIText
            DispAbs ModalDialog                     ; $A991 _ModalDialog
            DispAbs DetachResource                  ; $A992 _DetachResource
            DispAbs SetResPurge                     ; $A993 _SetResPurge
            DispAbs CurResFile                      ; $A994 _CurResFile
            DispAbs InitResources                   ; $A995 _InitResources
            DispAbs RsrcZoneInit                    ; $A996 _RsrcZoneInit
            DispAbs OpenResFile                     ; $A997 _OpenResFile
            DispAbs UseResFile                      ; $A998 _UseResFile
            DispAbs UpdateResFile                   ; $A999 _UpdateResFile
            DispAbs CloseResFile                    ; $A99A _CloseResFile
            DispAbs SetResLoad                      ; $A99B _SetResLoad
            DispAbs CountResources                  ; $A99C _CountResources
            DispAbs GetIndResource                  ; $A99D _GetIndResource
            DispAbs CountTypes                      ; $A99E _CountTypes
            DispAbs GetIndType                      ; $A99F _GetIndType
            DispAbs GetResource                     ; $A9A0 _GetResource
            DispAbs GetNamedResource                ; $A9A1 _GetNamedResource
            DispAbs LoadResource                    ; $A9A2 _LoadResource
            DispAbs ReleaseResource                 ; $A9A3 _ReleaseResource
            DispAbs HomeResFile                     ; $A9A4 _HomeResFile
            DispAbs SizeResource                    ; $A9A5 _SizeRsrc
            DispAbs GetResAttrs                     ; $A9A6 _GetResAttrs
            DispAbs SetResAttrs                     ; $A9A7 _SetResAttrs
            DispAbs GetResInfo                      ; $A9A8 _GetResInfo
            DispAbs SetResInfo                      ; $A9A9 _SetResInfo
            DispAbs ChangedResource                 ; $A9AA _ChangedResource
            DispAbs AddResource                     ; $A9AB _AddResource
            DispAbs AddReference                    ; $A9AC _AddReference
            DispAbs RmveResource                    ; $A9AD _RmveResource
            DispAbs RmveReference                   ; $A9AE _RmveReference
            DispAbs ResError                        ; $A9AF _ResError
            DispAbs WriteResource                   ; $A9B0 _WriteResource
            DispAbs CreateResFile                   ; $A9B1 _CreateResFile
            DispAbs DeskMgr                         ; $A9B2 _SystemEvent
            DispAbs SystemClick                     ; $A9B3 _SystemClick
            DispAbs SystemTask                      ; $A9B4 _SystemTask
            DispAbs SystemMenu                      ; $A9B5 _SystemMenu
            DispAbs OpenDeskAcc                     ; $A9B6 _OpenDeskAcc
            DispAbs CloseDeskAcc                    ; $A9B7 _CloseDeskAcc
            DispAbs GetPattern                      ; $A9B8 _GetPattern
            DispAbs GetCursor                       ; $A9B9 _GetCursor
            DispAbs GetString                       ; $A9BA _GetString
            DispAbs GetIcon                         ; $A9BB _GetIcon
            DispAbs GetPicture                      ; $A9BC _GetPicture
            DispAbs GetNewWindow                    ; $A9BD _GetNewWindow
            DispAbs GetNewControl                   ; $A9BE _GetNewControl
            DispAbs GetMenu                         ; $A9BF _GetRMenu
            DispAbs GetNewMBar                      ; $A9C0 _GetNewMBar
            DispAbs UniqueID                        ; $A9C1 _UniqueID
            DispAbs SystemEdit                      ; $A9C2 _SysEdit
            DispAbs KeyTrans                        ; $A9C3 _KeyTrans
            DispAbs OpenRFPerm                      ; $A9C4 _OpenRFPerm
            DispAbs RSRCMAPENTRY                    ; $A9C5 _RsrcMapEntry
            DispAbs SexyDate                        ; $A9C6 _SecondsToDate
            DispAbs Date2Secs                       ; $A9C7 _Date2Secs
            DispAbs SystemBeep                      ; $A9C8 _SysBeep
            DispAbs SystemError                     ; $A9C9 _SysError
            DispAbs PutIcon                         ; $A9CA _PutIcon
            DispAbs TEGetText                       ; $A9CB _TEGetText
            DispAbs TEInit                          ; $A9CC _TEInit
            DispAbs TEDispose                       ; $A9CD _TEDispose
            DispAbs TextBox                         ; $A9CE _TETextBox
            DispAbs TESetText                       ; $A9CF _TESetText
            DispAbs TECalText                       ; $A9D0 _TECalText
            DispAbs TESetSelect                     ; $A9D1 _TESetSelect
            DispAbs TENew                           ; $A9D2 _TENew
            DispAbs TEUpdate                        ; $A9D3 _TEUpdate
            DispAbs TEClick                         ; $A9D4 _TEClick
            DispAbs TECopy                          ; $A9D5 _TECopy
            DispAbs TECut                           ; $A9D6 _TECut
            DispAbs TEDelete                        ; $A9D7 _TEDelete
            DispAbs TEActivate                      ; $A9D8 _TEActivate
            DispAbs TEDeactivate                    ; $A9D9 _TEDeactivate
            DispAbs TEIdle                          ; $A9DA _TEIdle
            DispAbs TEPaste                         ; $A9DB _TEPaste
            DispAbs TEKey                           ; $A9DC _TEKey
            DispAbs TEScroll                        ; $A9DD _TEScroll
            DispAbs TEInsert                        ; $A9DE _TEInsert
            DispAbs TESetJust                       ; $A9DF _TESetAlignment
            DispAbs Munger                          ; $A9E0 _Munger
            DispAbs HandToHand                      ; $A9E1 _HandToHand
            DispAbs PtrToXHand                      ; $A9E2 _PtrToXHand
            DispAbs PtrToHand                       ; $A9E3 _PtrToHand
            DispAbs HandAndHand                     ; $A9E4 _HandAndHand
            DispAbs PackDispatcher                  ; $A9E5 _InitPack
            DispAbs InitAllPacks                    ; $A9E6 _InitAllPacks
            DispAbs Pack0                           ; $A9E7 _Pack0
            DispAbs Pack1                           ; $A9E8 _Pack1
            DispAbs Pack2                           ; $A9E9 _Pack2
            DispAbs Pack3                           ; $A9EA _Pack3
            DispAbs Pack4                           ; $A9EB _FP68K
            DispAbs Pack5                           ; $A9EC _Elems68K
            DispAbs Pack6                           ; $A9ED _Pack6
            DispAbs Pack7                           ; $A9EE _DECSTR68K
            DispAbs PtrAndHand                      ; $A9EF _PtrAndHand
            DispAbs Loader                          ; $A9F0 _LoadSeg
            DispAbs UnloadSeg                       ; $A9F1 _UnLoadSeg
            DispAbs Launch                          ; $A9F2 _Launch
            DispAbs Chain                           ; $A9F3 _Chain
            DispAbs ExitToShell                     ; $A9F4 _ExitToShell
            DispAbs GetAppParms                     ; $A9F5 _GetAppParms
            DispAbs GetResFileAttrs                 ; $A9F6 _GetResFileAttrs
            DispAbs SetResFileAttrs                 ; $A9F7 _SetResFileAttrs
            DispAbs MethodDispatch                  ; $A9F8 _MethodDispatch
            DispAbs InfoScrap                       ; $A9F9 _InfoScrap
            DispAbs UnloadScrap                     ; $A9FA _UnloadScrap
            DispAbs LoadScrap                       ; $A9FB _LoadScrap
            DispAbs ZeroScrap                       ; $A9FC _ZeroScrap
            DispAbs GetScrap                        ; $A9FD _GetScrap
            DispAbs PutScrap                        ; $A9FE _PutScrap
            DispBad                                 ; $A9FF _Debugger
            DispAbs OpenCPort                       ; $AA00 _OpenCPort
            DispAbs InitCPort                       ; $AA01 _InitCPort
            DispAbs CloseCPort                      ; $AA02
            DispAbs NewPixMap                       ; $AA03 _NewPixMap
            DispAbs DisposPixMap                    ; $AA04 _DisposPixMap
            DispAbs CopyPixMap                      ; $AA05 _CopyPixMap
            DispAbs SETCPORTPIX                     ; $AA06 _SetPortPix
            DispAbs NewPixPat                       ; $AA07 _NewPixPat
            DispAbs DisposCCursor                   ; $AA08 _DisposPixPat
            DispAbs CopyPixPat                      ; $AA09 _CopyPixPat
            DispAbs PenPixPat                       ; $AA0A _PenPixPat
            DispAbs BackPixPat                      ; $AA0B _BackPixPat
            DispAbs GETPIXPAT                       ; $AA0C _GetPixPat
            DispAbs MAKERGBPAT                      ; $AA0D _MakeRGBPat
            DispAbs FillCRect                       ; $AA0E _FillCRect
            DispAbs FillCOval                       ; $AA0F _FillCOval
            DispAbs FillCRoundRect                  ; $AA10 _FillCRoundRect
            DispAbs FillCArc                        ; $AA11 _FillCArc
            DispAbs FillCRgn                        ; $AA12 _FillCRgn
            DispAbs FillCPoly                       ; $AA13 _FillCPoly
            DispAbs RGBForeColor                    ; $AA14 _RGBForeColor
            DispAbs RGBBackColor                    ; $AA15 _RGBBackColor
            DispAbs SetCPixel                       ; $AA16 _SetCPixel
            DispAbs GetCPixel                       ; $AA17 _GetCPixel
            DispAbs GETCTABLE                       ; $AA18 _GetCTable
            DispAbs GetForeColor                    ; $AA19 _GetForeColor
            DispAbs GetBackColor                    ; $AA1A _GetBackColor
            DispAbs GETCCURSOR                      ; $AA1B _GetCCursor
            DispAbs SetCCursor                      ; $AA1C _SetCCursor
            DispAbs AllocCursor                     ; $AA1D _AllocCursor
            DispAbs GetCIcon                        ; $AA1E _GetCIcon
            DispAbs PlotCIcon                       ; $AA1F _PlotCIcon
            DispAbs OpenCPicture                    ; $AA20 _OpenCPicture
            DispAbs OPCOLOR                         ; $AA21 _OpColor
            DispAbs HiliteColor                     ; $AA22 _HiliteColor
            DispAbs CharExtra                       ; $AA23 _CharExtra
            DispAbs DisposCTable                    ; $AA24 _DisposCTable
            DispAbs DisposCIcon                     ; $AA25 _DisposCIcon
            DispAbs DisposCCursor                   ; $AA26 _DisposCCursor
            DispAbs GetMaxDevice                    ; $AA27 _GetMaxDevice
            DispAbs GETCTSEED                       ; $AA28 _GetCTSeed
            DispAbs GetDeviceList                   ; $AA29 _GetDeviceList
            DispAbs GetMainDevice                   ; $AA2A _GetMainDevice
            DispAbs GetNextDevice                   ; $AA2B _GetNextDevice
            DispAbs TestDeviceAttribute             ; $AA2C _TestDeviceAttribute
            DispAbs SetDeviceAttribute              ; $AA2D _SetDeviceAttribute
            DispAbs InitGDevice                     ; $AA2E _InitGDevice
            DispAbs NewGDevice                      ; $AA2F _NewGDevice
            DispAbs DisposGDevice                   ; $AA30 _DisposGDevice
            DispAbs SetGDevice                      ; $AA31 _SetGDevice
            DispAbs GetGDevice                      ; $AA32 _GetGDevice
            DispAbs Color2Index                     ; $AA33 _Color2Index
            DispAbs Index2Color                     ; $AA34 _Index2Color
            DispAbs InvertColor                     ; $AA35 _InvertColor
            DispAbs RealColor                       ; $AA36 _RealColor
            DispAbs GetSubTable                     ; $AA37 _GetSubTable
            DispAbs UpdatePixMap                    ; $AA38 _UpdatePixMap
            DispAbs MakeITable                      ; $AA39 _MakeITable
            DispAbs AddSearch                       ; $AA3A _AddSearch
            DispAbs AddComp                         ; $AA3B _AddComp
            DispAbs SetClientID                     ; $AA3C _SetClientID
            DispAbs ProtectEntry                    ; $AA3D _ProtectEntry
            DispAbs ReserveEntry                    ; $AA3E _ReserveEntry
            DispAbs SetEntries                      ; $AA3F _SetEntries
            DispAbs QDError                         ; $AA40 _QDError
            DispAbs SetWinColor                     ; $AA41 _SetWinColor
            DispAbs GetAuxWin                       ; $AA42 _GetAuxWin
            DispAbs SetCtlColor                     ; $AA43 _SetCtlColor
            DispAbs GetAuxCtl                       ; $AA44 _GetAuxCtl
            DispAbs NewCWindow                      ; $AA45 _NewCWindow
            DispAbs GetNewCWindow                   ; $AA46 _GetNewCWindow
            DispAbs SetDeskCPat                     ; $AA47 _SetDeskCPat
            DispAbs GetCWMgrPort                    ; $AA48 _GetCWMgrPort
            DispAbs SaveEntries                     ; $AA49 _SaveEntries
            DispAbs RestoreEntries                  ; $AA4A _RestoreEntries
            DispAbs NewCDialog                      ; $AA4B _NewCDialog
            DispAbs DelSearch                       ; $AA4C _DelSearch
            DispAbs DelComp                         ; $AA4D _DelComp
            DispAbs SetStdCProcs                    ; $AA4E _SetStdCProcs
            DispAbs CALCCMASK                       ; $AA4F _CalcCMask
            DispAbs SEEDCFILL                       ; $AA50 _SeedCFill
            DispBad                                 ; $AA51 _CopyDeepMask
            DispBad                                 ; $AA52 _HFSPinaforeDispatch
            DispBad                                 ; $AA53
            DispBad                                 ; $AA54
            DispBad                                 ; $AA55
            DispBad                                 ; $AA56
            DispBad                                 ; $AA57 _DockingDispatch
            DispBad                                 ; $AA58
            DispBad                                 ; $AA59
            DispBad                                 ; $AA5A
            DispBad                                 ; $AA5B
            DispBad                                 ; $AA5C
            DispBad                                 ; $AA5D
            DispBad                                 ; $AA5E
            DispBad                                 ; $AA5F
            DispAbs DelMCEntries                    ; $AA60 _DelMCEntries
            DispAbs GetMCInfo                       ; $AA61 _GetMCInfo
            DispAbs SetMCInfo                       ; $AA62 _SetMCInfo
            DispAbs DispMCInfo                      ; $AA63 _DispMCInfo
            DispAbs GetMCEntry                      ; $AA64 _GetMCEntry
            DispAbs SetMCEntries                    ; $AA65 _SetMCEntries
            DispAbs MenuChoice                      ; $AA66 _MenuChoice
            DispBad                                 ; $AA67 _ModalDialogMenuSetup
            DispBad                                 ; $AA68 _DialogDispatch
            DispBad                                 ; $AA69
            DispBad                                 ; $AA6A
            DispBad                                 ; $AA6B
            DispBad                                 ; $AA6C
            DispBad                                 ; $AA6D
            DispBad                                 ; $AA6E
            DispBad                                 ; $AA6F
            DispBad                                 ; $AA70
            DispBad                                 ; $AA71
            DispBad                                 ; $AA72
            DispBad                                 ; $AA73
            DispBad                                 ; $AA74
            DispBad                                 ; $AA75
            DispBad                                 ; $AA76
            DispBad                                 ; $AA77
            DispBad                                 ; $AA78
            DispBad                                 ; $AA79
            DispBad                                 ; $AA7A
            DispBad                                 ; $AA7B
            DispBad                                 ; $AA7C
            DispBad                                 ; $AA7D
            DispBad                                 ; $AA7E
            DispBad                                 ; $AA7F
            DispBad                                 ; $AA80
            DispBad                                 ; $AA81
            DispBad                                 ; $AA82
            DispBad                                 ; $AA83
            DispBad                                 ; $AA84
            DispBad                                 ; $AA85
            DispBad                                 ; $AA86
            DispBad                                 ; $AA87
            DispBad                                 ; $AA88
            DispBad                                 ; $AA89
            DispBad                                 ; $AA8A
            DispBad                                 ; $AA8B
            DispBad                                 ; $AA8C
            DispBad                                 ; $AA8D
            DispBad                                 ; $AA8E
            DispBad                                 ; $AA8F
            DispAbs InitPalettes                    ; $AA90 _InitPalettes
            DispAbs NewPalette                      ; $AA91 _NewPalette
            DispAbs GetNewPalette                   ; $AA92 _GetNewPalette
            DispAbs DisposePalette                  ; $AA93 _DisposePalette
            DispAbs ACTIVATEPALETTE                 ; $AA94 _ActivatePalette
            DispAbs SetPalette                      ; $AA95 _SetPalette
            DispAbs GetPalette                      ; $AA96 _GetPalette
            DispAbs PmForeColor                     ; $AA97 _PmForeColor
            DispAbs PmBackColor                     ; $AA98 _PmBackColor
            DispAbs AnimateEntry                    ; $AA99 _AnimateEntry
            DispAbs AnimatePalette                  ; $AA9A _AnimatePalette
            DispAbs GetEntryColor                   ; $AA9B _GetEntryColor
            DispAbs SetEntryColor                   ; $AA9C _SetEntryColor
            DispAbs GetEntryUsage                   ; $AA9D _GetEntryUsage
            DispAbs SetEntryUsage                   ; $AA9E _SetEntryUsage
            DispAbs CTab2Palette                    ; $AA9F _CTab2Palette
            DispAbs Palette2CTab                    ; $AAA0 _Palette2CTab
            DispAbs CopyPalette                     ; $AAA1 _CopyPalette
            DispAbs PMgrDispatch                    ; $AAA2 _PaletteDispatch
            DispBad                                 ; $AAA3
            DispBad                                 ; $AAA4
            DispBad                                 ; $AAA5
            DispBad                                 ; $AAA6
            DispBad                                 ; $AAA7
            DispBad                                 ; $AAA8
            DispBad                                 ; $AAA9
            DispBad                                 ; $AAAA
            DispBad                                 ; $AAAB
            DispBad                                 ; $AAAC
            DispBad                                 ; $AAAD
            DispBad                                 ; $AAAE
            DispBad                                 ; $AAAF
            DispBad                                 ; $AAB0
            DispBad                                 ; $AAB1
            DispBad                                 ; $AAB2
            DispBad                                 ; $AAB3
            DispBad                                 ; $AAB4
            DispBad                                 ; $AAB5
            DispBad                                 ; $AAB6
            DispBad                                 ; $AAB7
            DispBad                                 ; $AAB8
            DispBad                                 ; $AAB9
            DispBad                                 ; $AABA
            DispBad                                 ; $AABB
            DispBad                                 ; $AABC
            DispBad                                 ; $AABD
            DispBad                                 ; $AABE
            DispBad                                 ; $AABF
            DispBad                                 ; $AAC0
            DispBad                                 ; $AAC1
            DispBad                                 ; $AAC2
            DispBad                                 ; $AAC3
            DispBad                                 ; $AAC4
            DispBad                                 ; $AAC5
            DispBad                                 ; $AAC6
            DispBad                                 ; $AAC7
            DispBad                                 ; $AAC8
            DispBad                                 ; $AAC9
            DispBad                                 ; $AACA
            DispBad                                 ; $AACB
            DispBad                                 ; $AACC
            DispBad                                 ; $AACD
            DispBad                                 ; $AACE
            DispBad                                 ; $AACF
            DispBad                                 ; $AAD0
            DispBad                                 ; $AAD1
            DispBad                                 ; $AAD2
            DispBad                                 ; $AAD3
            DispBad                                 ; $AAD4
            DispBad                                 ; $AAD5
            DispBad                                 ; $AAD6
            DispBad                                 ; $AAD7
            DispBad                                 ; $AAD8
            DispBad                                 ; $AAD9
            DispBad                                 ; $AADA
            DispBad                                 ; $AADB _CursorADBDispatch
            DispBad                                 ; $AADC
            DispBad                                 ; $AADD
            DispBad                                 ; $AADE
            DispBad                                 ; $AADF
            DispBad                                 ; $AAE0
            DispBad                                 ; $AAE1
            DispBad                                 ; $AAE2
            DispBad                                 ; $AAE3
            DispBad                                 ; $AAE4
            DispBad                                 ; $AAE5
            DispBad                                 ; $AAE6
            DispBad                                 ; $AAE7
            DispBad                                 ; $AAE8
            DispBad                                 ; $AAE9
            DispBad                                 ; $AAEA
            DispBad                                 ; $AAEB
            DispBad                                 ; $AAEC
            DispBad                                 ; $AAED
            DispBad                                 ; $AAEE
            DispBad                                 ; $AAEF
            DispBad                                 ; $AAF0
            DispBad                                 ; $AAF1
            DispBad                                 ; $AAF2
            DispBad                                 ; $AAF3
            DispBad                                 ; $AAF4
            DispBad                                 ; $AAF5
            DispBad                                 ; $AAF6
            DispBad                                 ; $AAF7
            DispBad                                 ; $AAF8
            DispBad                                 ; $AAF9
            DispBad                                 ; $AAFA _InitApplication
            DispBad                                 ; $AAFB _CleanupApplication
            DispBad                                 ; $AAFC
            DispBad                                 ; $AAFD
            DispBad                                 ; $AAFE
            DispBad                                 ; $AAFF
            DispAbs BITBLT                          ; $AB00
            DispAbs BitsToMap                       ; $AB01
            DispAbs BitsToPix                       ; $AB02
            DispAbs JACKSONPOLLOCK                  ; $AB03
            DispAbs ColorMap                        ; $AB04
            DispAbs CopyHandle                      ; $AB05
            DispAbs CullPoints                      ; $AB06
            DispAbs DPutPicByte                     ; $AB07
            DispAbs DPutPicOp                       ; $AB08
            DispAbs DrawArc                         ; $AB09
            DispAbs DrawLine                        ; $AB0A
            DispAbs DrawSlab                        ; $AB0B
            DispAbs FASTSLABMODE                    ; $AB0C
            DispAbs GetSeek                         ; $AB0D
            DispAbs MAKESCALETBL                    ; $AB0E
            DispAbs CheckPic                        ; $AB0F
            DispAbs DoLine                          ; $AB10
            DispAbs OLDPATTONEW                     ; $AB11
            DispAbs PackRgn                         ; $AB12
            DispAbs PATCONVERT                      ; $AB13
            DispAbs PATDITHER                       ; $AB14
            DispAbs PATEXPAND                       ; $AB15
            DispAbs PINIT                           ; $AB16
            DispAbs PortToMap                       ; $AB17
            DispAbs PUSHVERB                        ; $AB18
            DispAbs PutLine                         ; $AB19
            DispAbs PutOval                         ; $AB1A
            DispAbs PutRgn                          ; $AB1B
            DispAbs NewTempBuffer                   ; $AB1C
            DispAbs QDEXTDISPATCHER                 ; $AB1D _QDExtensions
            DispAbs DisposeTempBuffer               ; $AB1E
            DispAbs RgnBlt                          ; $AB1F
            DispAbs RgnOp                           ; $AB20
            DispAbs RSECT                           ; $AB21
            DispAbs SeekRgn                         ; $AB22
            DispAbs SetFillPat                      ; $AB23
            DispAbs SETUPSTRETCH                    ; $AB24
            DispAbs SLABMODE                        ; $AB25
            DispAbs SortPoints                      ; $AB26
            DispAbs StretchBits                     ; $AB27
            DispAbs STDDEVLOOP                      ; $AB28
            DispAbs TrimRect                        ; $AB29
            DispAbs XorSlab                         ; $AB2A
            DispAbs EXTBL                           ; $AB2B
            DispBad                                 ; $AB2C
            DispAbs NEWTEMPHANDLE                   ; $AB2D
            DispAbs PATEXTBL                        ; $AB2E
            DispBad                                 ; $AB2F
            DispAbs bMAIN0                          ; $AB30
            DispAbs bMAIN1                          ; $AB31
            DispAbs bMAIN2                          ; $AB32
            DispAbs bMAIN3                          ; $AB33
            DispAbs bSETUP8                         ; $AB34
            DispAbs bMAIN9                          ; $AB35
            DispAbs bSETUP10                        ; $AB36
            DispAbs bMAIN11                         ; $AB37
            DispAbs bXMAIN8                         ; $AB38
            DispAbs bXMAIN9                         ; $AB39
            DispAbs bXMAIN10                        ; $AB3A
            DispAbs bXMAIN11                        ; $AB3B
            DispAbs bcMain0                         ; $AB3C
            DispAbs bcMain1                         ; $AB3D
            DispAbs bHilite                         ; $AB3E
            DispAbs bcMain3                         ; $AB3F
            DispAbs bEND0                           ; $AB40
            DispAbs bEND1                           ; $AB41
            DispAbs bEND2                           ; $AB42
            DispAbs bEND3                           ; $AB43
            DispAbs bLONG8                          ; $AB44
            DispAbs bEND9                           ; $AB45
            DispAbs bEND10                          ; $AB46
            DispAbs bEND11                          ; $AB47
            DispAbs bXLONG8                         ; $AB48
            DispAbs bXEND9                          ; $AB49
            DispAbs bXEND10                         ; $AB4A
            DispAbs bXEND11                         ; $AB4B
            DispAbs bcEnd0                          ; $AB4C
            DispAbs bcEnd1                          ; $AB4D
            DispAbs bSloHilite                      ; $AB4E
            DispAbs bcEnd3                          ; $AB4F
            DispAbs bAvg                            ; $AB50
            DispAbs bAddPin                         ; $AB51
            DispAbs bAddOver                        ; $AB52
            DispAbs bSubPin                         ; $AB53
            DispAbs bTransparent                    ; $AB54
            DispAbs bMax                            ; $AB55
            DispAbs bSubOver                        ; $AB56
            DispAbs bMin                            ; $AB57
            DispAbs bSetup0                         ; $AB58
            DispAbs bLeft0                          ; $AB59
            DispAbs rMASK0                          ; $AB5A
            DispAbs rMASK1                          ; $AB5B
            DispAbs rMASK2                          ; $AB5C
            DispAbs rMASK3                          ; $AB5D
            DispAbs rMASK8                          ; $AB5E
            DispAbs rMASK9                          ; $AB5F
            DispAbs rMASK10                         ; $AB60
            DispAbs rMASK11                         ; $AB61
            DispAbs rXMASK8                         ; $AB62
            DispAbs rXMASK9                         ; $AB63
            DispAbs rXMASK10                        ; $AB64
            DispAbs rXMASK11                        ; $AB65
            DispAbs rAvg                            ; $AB66
            DispAbs rAddPin                         ; $AB67
            DispAbs rAddOver                        ; $AB68
            DispAbs rSubPin                         ; $AB69
            DispAbs rTransparent                    ; $AB6A
            DispAbs rMax                            ; $AB6B
            DispAbs rSubOver                        ; $AB6C
            DispAbs rMin                            ; $AB6D
            DispAbs rcMask0                         ; $AB6E
            DispAbs rcMask1                         ; $AB6F
            DispAbs rslowHilite                     ; $AB70
            DispAbs rcMask3                         ; $AB71
            DispAbs rHilite                         ; $AB72
            DispAbs stMASK0                         ; $AB73
            DispAbs stMASK1                         ; $AB74
            DispAbs stMASK2                         ; $AB75
            DispAbs stMASK3                         ; $AB76
            DispAbs stAvg                           ; $AB77
            DispAbs stAddPin                        ; $AB78
            DispAbs stAddOver                       ; $AB79
            DispAbs stSubPin                        ; $AB7A
            DispAbs stTransparent                   ; $AB7B
            DispAbs stMax                           ; $AB7C
            DispAbs stSubOver                       ; $AB7D
            DispAbs stMin                           ; $AB7E
            DispAbs stHilite                        ; $AB7F
            DispAbs SLMASK8                         ; $AB80
            DispAbs SLMASK9                         ; $AB81
            DispAbs SLMASK10                        ; $AB82
            DispAbs SLMASK11                        ; $AB83
            DispAbs SLXMASK8                        ; $AB84
            DispAbs SLXMASK9                        ; $AB85
            DispAbs SLXMASK10                       ; $AB86
            DispAbs SLXMASK11                       ; $AB87
            DispAbs SLAVG                           ; $AB88
            DispAbs SLADDPIN                        ; $AB89
            DispAbs SLADDOVER                       ; $AB8A
            DispAbs SLSUBPIN                        ; $AB8B
            DispAbs SLTRANSPARENT                   ; $AB8C
            DispAbs SLMAX                           ; $AB8D
            DispAbs SLSUBOVER                       ; $AB8E
            DispAbs SLMIN                           ; $AB8F
            DispAbs SLHILITE                        ; $AB90
            DispAbs ITabMatch                       ; $AB91
            DispAbs COLORTHING2INDEX                ; $AB92
            DispBad                                 ; $AB93
            DispAbs ALLOCRUNBUF                     ; $AB94
            DispAbs InitRgn                         ; $AB95
            DispAbs scaleBlt                        ; $AB96
            DispAbs STNOSTACK                       ; $AB97
            DispAbs BLITCASE                        ; $AB98
            DispAbs STSCANLOOP                      ; $AB99
            DispAbs PicItem1                        ; $AB9A
            DispAbs MAKEGRAYITAB                    ; $AB9B
            DispAbs FASTLINE                        ; $AB9C
            DispAbs FASTSLANT                       ; $AB9D
            DispAbs BitsDevLoop                     ; $AB9E
            DispBad                                 ; $AB9F
            DispAbs rArith16Tab                     ; $ABA0
            DispAbs RARITH32TAB                     ; $ABA1
            DispAbs RHILITETAB                      ; $ABA2
            DispAbs gsRunTbl                        ; $ABA3
            DispAbs gsExpTbl                        ; $ABA4
            DispAbs gsSeekTbl                       ; $ABA5
            DispAbs STARITH16TAB                    ; $ABA6
            DispAbs STARITH32TAB                    ; $ABA7
            DispAbs STCOLORTAB                      ; $ABA8
            DispAbs STGRAYTAB                       ; $ABA9
            DispAbs STSEARCHTAB                     ; $ABAA
            DispAbs SCALEINDEXEDTOINDEXED           ; $ABAB
            DispAbs SCINDTAB1                       ; $ABAC
            DispAbs SCINDTAB2                       ; $ABAD
            DispAbs SCINDTAB4                       ; $ABAE
            DispAbs SCINDTAB8                       ; $ABAF
            DispAbs SCINDTAB16                      ; $ABB0
            DispAbs SCINDTAB32                      ; $ABB1
            DispAbs SCDIRTAB1                       ; $ABB2
            DispAbs SCDIRTAB2                       ; $ABB3
            DispAbs SCDIRTAB4                       ; $ABB4
            DispAbs SCDIRTAB8                       ; $ABB5
            DispAbs SCDIRTAB16                      ; $ABB6
            DispAbs SCDIRTAB32                      ; $ABB7
            DispAbs bArith16Tab                     ; $ABB8
            DispAbs bArith32Tab                     ; $ABB9
            DispAbs bHiliteTab                      ; $ABBA
            DispAbs BARITH16SETUP                   ; $ABBB
            DispAbs BARITH32SETUP                   ; $ABBC
            DispAbs SLARITH16TAB                    ; $ABBD
            DispAbs SLARITH32TAB                    ; $ABBE
            DispBad                                 ; $ABBF
            DispBad                                 ; $ABC0
            DispBad                                 ; $ABC1
            DispBad                                 ; $ABC2
            DispBad                                 ; $ABC3
            DispBad                                 ; $ABC4
            DispBad                                 ; $ABC5
            DispBad                                 ; $ABC6
            DispBad                                 ; $ABC7
            DispBad                                 ; $ABC8
            DispBad                                 ; $ABC9 _IconDispatch
            DispBad                                 ; $ABCA _DeviceLoop
            DispBad                                 ; $ABCB
            DispBad                                 ; $ABCC
            DispBad                                 ; $ABCD
            DispBad                                 ; $ABCE
            DispBad                                 ; $ABCF
            DispBad                                 ; $ABD0
            DispBad                                 ; $ABD1
            DispBad                                 ; $ABD2
            DispBad                                 ; $ABD3
            DispBad                                 ; $ABD4
            DispBad                                 ; $ABD5
            DispBad                                 ; $ABD6
            DispBad                                 ; $ABD7
            DispBad                                 ; $ABD8
            DispBad                                 ; $ABD9
            DispBad                                 ; $ABDA
            DispBad                                 ; $ABDB
            DispBad                                 ; $ABDC
            DispBad                                 ; $ABDD
            DispBad                                 ; $ABDE
            DispBad                                 ; $ABDF
            DispBad                                 ; $ABE0
            DispBad                                 ; $ABE1
            DispBad                                 ; $ABE2
            DispBad                                 ; $ABE3
            DispBad                                 ; $ABE4
            DispBad                                 ; $ABE5
            DispBad                                 ; $ABE6
            DispBad                                 ; $ABE7
            DispBad                                 ; $ABE8
            DispBad                                 ; $ABE9
            DispBad                                 ; $ABEA
            DispBad                                 ; $ABEB _DisplayDispatch
            DispBad                                 ; $ABEC
            DispBad                                 ; $ABED
            DispBad                                 ; $ABEE
            DispBad                                 ; $ABEF
            DispBad                                 ; $ABF0
            DispBad                                 ; $ABF1
            DispBad                                 ; $ABF2
            DispBad                                 ; $ABF3
            DispBad                                 ; $ABF4
            DispBad                                 ; $ABF5
            DispBad                                 ; $ABF6
            DispBad                                 ; $ABF7 _SynchIdleTime
            DispAbs StdOpcodeProc                   ; $ABF8 _StdOpcodeProc
            DispBad                                 ; $ABF9
            DispBad                                 ; $ABFA
            DispBad                                 ; $ABFB
            DispBad                                 ; $ABFC
            DispBad                                 ; $ABFD
            DispBad                                 ; $ABFE
            DispBad                                 ; $ABFF _DebugStr
            DispAbs Open                            ; $A000 _Open
            DispAbs Close                           ; $A001 _Close
            DispAbs Read                            ; $A002 _Read
            DispAbs Write                           ; $A003 _Write
            DispAbs Control                         ; $A004 _Control
            DispAbs Status                          ; $A005 _Status
            DispAbs KillIO                          ; $A006 _KillIO
            DispAbs GetVolInfo                      ; $A007 _GetVolInfo
            DispAbs FileCreate                      ; $A008 _Create
            DispAbs FileDelete                      ; $A009 _Delete
            DispAbs OpenRF                          ; $A00A _OpenRF
            DispAbs ReName                          ; $A00B _Rename
            DispAbs GetFileInfo                     ; $A00C _GetFileInfo
            DispAbs SetFileInfo                     ; $A00D _SetFileInfo
            DispAbs UnmountVol                      ; $A00E _UnmountVol
            DispAbs MountVol                        ; $A00F _MountVol
            DispAbs FileAlloc                       ; $A010 _Allocate
            DispAbs GetEOF                          ; $A011 _GetEOF
            DispAbs SetEOF                          ; $A012 _SetEOF
            DispAbs FlushVol                        ; $A013 _FlushVol
            DispAbs GetVol                          ; $A014 _GetVol
            DispAbs SetVol                          ; $A015 _SetVol
            DispAbs FInitQueue                      ; $A016 _FInitQueue
            DispAbs Eject_2                         ; $A017 _Eject
            DispAbs GetFPos                         ; $A018 _GetFPos
            DispAbs InitZone                        ; $A019 _InitZone
            DispAbs GetZone                         ; $A01A
            DispAbs SetZone                         ; $A01B _SetZone
            DispAbs FreeMem                         ; $A01C _FreeMem
            DispAbs MaxMem                          ; $A01D
            DispAbs NewPtr                          ; $A01E
            DispAbs DisposePtr                      ; $A01F _DisposPtr
            DispAbs SetPtrSize                      ; $A020 _SetPtrSize
            DispAbs GetPtrSize                      ; $A021 _GetPtrSize
            DispAbs NwHandle                        ; $A022
            DispAbs DsposeHandle                    ; $A023 _DisposHandle
            DispAbs SetHandleSize                   ; $A024 _SetHandleSize
            DispAbs GetHandleSize                   ; $A025 _GetHandleSize
            DispAbs HandleZone                      ; $A026
            DispAbs ReAllocHandle                   ; $A027 _ReallocHandle
            DispAbs RecoverHandle                   ; $A028
            DispAbs HLock                           ; $A029 _HLock
            DispAbs HUnlock                         ; $A02A _HUnlock
            DispAbs EmptyHandle                     ; $A02B _EmptyHandle
            DispAbs InitApplZone                    ; $A02C _InitApplZone
            DispAbs SetApplLimit                    ; $A02D _SetApplLimit
            DispAbs BlockMove68020                  ; $A02E _BlockMove
            DispAbs Events                          ; $A02F _PostEvent
            DispAbs OSEventAvail                    ; $A030 _OSEventAvail
            DispAbs GetOSEvent                      ; $A031 _GetOSEvent
            DispAbs FlushEvents                     ; $A032 _FlushEvents
            DispAbs VBLCore                         ; $A033 _VInstall
            DispAbs VRemove                         ; $A034 _VRemove
            DispAbs Offline                         ; $A035 _OffLine
            DispAbs MoreMasters                     ; $A036 _MoreMasters
            DispAbs ReadParam                       ; $A037
            DispAbs WriteParam                      ; $A038 _WriteParam
            DispAbs ReadDateTime                    ; $A039 _ReadDateTime
            DispAbs SetDateTimeTrap                 ; $A03A _SetDateTime
            DispAbs Delay                           ; $A03B _Delay
            DispAbs CmpString                       ; $A03C _CmpString
            DispAbs DrvrInstall                     ; $A03D _DrvrInstall
            DispAbs DrvrRemove                      ; $A03E _DrvrRemove
            DispAbs InitUtil                        ; $A03F _InitUtil
            DispAbs ResrvMem                        ; $A040 _ResrvMem
            DispAbs SetFilLock                      ; $A041 _SetFilLock
            DispAbs RstFilLock                      ; $A042 _RstFilLock
            DispAbs SetFilType                      ; $A043 _SetFilType
            DispAbs SetFPos                         ; $A044 _SetFPos
            DispAbs FlushFile                       ; $A045 _FlushFile
            DispAbs GetTrapAddress                  ; $A046
            DispAbs SetTrapAddress                  ; $A047 _SetTrapAddress
            DispAbs PtrZone                         ; $A048
            DispAbs HPurge                          ; $A049 _HPurge
            DispAbs HNoPurge                        ; $A04A _HNoPurge
            DispAbs SetGrowZone                     ; $A04B _SetGrowZone
            DispAbs CompactMem                      ; $A04C _CompactMem
            DispAbs PurgeMem                        ; $A04D _PurgeMem
            DispAbs AddDrive                        ; $A04E _AddDrive
            DispAbs InstallRDrivers                 ; $A04F _RDrvrInstall
            DispAbs RelStringTrap                   ; $A050 _RelString
            DispAbs ReadXPRam                       ; $A051 _ReadXPRam
            DispAbs WriteXPRam                      ; $A052 _WriteXPRam
            DispAbs ClkNoMem                        ; $A053
            DispAbs uprstring                       ; $A054 _UpperString
            DispAbs StripAddress                    ; $A055 _StripAddress
            DispAbs LWRSTRING                       ; $A056 _LowerText
            DispAbs SetApplBase                     ; $A057 _SetAppBase
            DispAbs InsTime                         ; $A058 _InsTime
            DispAbs TimeMgr                         ; $A059 _RmvTime
            DispAbs PrimeTime                       ; $A05A _PrimeTime
            DispAbs PowerOff                        ; $A05B _PowerOff
            DispAbs MEMORYDISPATCH                  ; $A05C _MemoryDispatch
            DispBad                                 ; $A05D _SwapMMUMode
            DispAbs __NMINSTALL                     ; $A05E _NMInstall
            DispAbs __NMREMOVE                      ; $A05F _NMRemove
            DispAbs TurboFS                         ; $A060 _FSDispatch
            DispAbs MaxBlock                        ; $A061 _MaxBlock
            DispAbs PurgeSpace                      ; $A062
            DispAbs MaxApplZone                     ; $A063 _MaxApplZone
            DispAbs MoveHHi                         ; $A064 _MoveHHi
            DispAbs StackSpace                      ; $A065 _StackSpace
            DispAbs NewEmptyHandle                  ; $A066
            DispAbs HRSRC                           ; $A067 _HSetRBit
            DispAbs HNoRSRC                         ; $A068 _HClrRBit
            DispAbs HGetFlags                       ; $A069 _HGetState
            DispAbs HSetFlags                       ; $A06A _HSetState
            DispAbs TMProc                          ; $A06B
            DispAbs InitFS                          ; $A06C _InitFS
            DispAbs InitEvents                      ; $A06D _InitEvents
            DispAbs SlotManager                     ; $A06E _SlotManager
            DispAbs SlotVInstall                    ; $A06F _SlotVInstall
            DispAbs SlotVRemove                     ; $A070 _SlotVRemove
            DispAbs AttachVBL                       ; $A071 _AttachVBL
            DispAbs DoVBLTask                       ; $A072 _DoVBLTask
            DispBad                                 ; $A073
            DispAbs CacheTrap                       ; $A074
            DispAbs SIntInstall                     ; $A075 _SIntInstall
            DispAbs SIntRemove                      ; $A076 _SIntRemove
            DispAbs KBDMngr                         ; $A077 _CountADBs
            DispAbs GetIndADB                       ; $A078 _GetIndADB
            DispAbs GetADBInfo                      ; $A079 _GetADBInfo
            DispAbs SetADBInfo                      ; $A07A _SetADBInfo
            DispAbs ADBReInit                       ; $A07B _ADBReInit
            DispAbs ADBOp                           ; $A07C _ADBOp
            DispAbs GetDefaultStartup               ; $A07D _GetDefaultStartup
            DispAbs SetDefaultStartup               ; $A07E _SetDefaultStartup
            DispAbs InternalWait                    ; $A07F _InternalWait
            DispAbs GetVideoDefault                 ; $A080 _GetVideoDefault
            DispAbs SetVideoDefault                 ; $A081 _SetVideoDefault
            DispAbs DTCore                          ; $A082 _DTInstall
            DispAbs SetOSDefault                    ; $A083 _SetOSDefault
            DispAbs GetOSDefault                    ; $A084 _GetOSDefault
            DispAbs PmgrOp                          ; $A085 _PMgrOp
            DispAbs IOPMGR                          ; $A086 _IOPInfoAccess
            DispAbs IOPMsgRequest                   ; $A087 _IOPMsgRequest
            DispAbs IOPMOVEDATA                     ; $A088 _IOPMoveData
            DispBad                                 ; $A089
            DispAbs GoToSleep                       ; $A08A _Sleep
            DispBad                                 ; $A08B _CommToolboxDispatch
            DispBad                                 ; $A08C
            DispAbs DebugUtil                       ; $A08D _DebugUtil
            DispBad                                 ; $A08E
            DispBad                                 ; $A08F _DeferUserFn
            DispAbs SYSENVIRONS                     ; $A090 _SysEnvirons
            DispAbs Translate24To32                 ; $A091 _Translate24To32
            DispAbs EgretDispatch                   ; $A092 _EgretDispatch
            DispBad                                 ; $A093
            DispBad                                 ; $A094
            DispBad                                 ; $A095
            DispBad                                 ; $A096
            DispBad                                 ; $A097
            DispAbs HWPRIV                          ; $A098
            DispBad                                 ; $A099
            DispBad                                 ; $A09A
            DispBad                                 ; $A09B
            DispBad                                 ; $A09C
            DispBad                                 ; $A09D _MoveHLow
            DispBad                                 ; $A09E
            DispAbs PowerDispatch                   ; $A09F _PowerDispatch
            DispBad                                 ; $A0A0
            DispBad                                 ; $A0A1
            DispBad                                 ; $A0A2
            DispBad                                 ; $A0A3
            DispBad                                 ; $A0A4 _FigmentDispatch
            DispBad                                 ; $A0A5
            DispAbs vRMgrStdEntry                   ; $A0A6
            DispAbs VRMGRSTDEXIT                    ; $A0A7
            DispBad                                 ; $A0A8
            DispBad                                 ; $A0A9
            DispBad                                 ; $A0AA
            DispBad                                 ; $A0AB
            DispBad                                 ; $A0AC
            DispAbs GestaltTrap_                    ; $A0AD
            DispBad                                 ; $A0AE
            DispAbs VMTCHECK                        ; $A0AF
            DispAbs vCheckRemount                   ; $A0B0
            DispAbs vDtrmV2                         ; $A0B1
            DispAbs vFindDrive                      ; $A0B2
            DispAbs vFClose                         ; $A0B3
            DispAbs vFlushMDB                       ; $A0B4
            DispAbs vGoDriver                       ; $A0B5
            DispAbs vWaitUntil                      ; $A0B6
            DispAbs vSyncWait                       ; $A0B7
            DispAbs SndAppDead                      ; $A0B8 _SndAppDead
            DispAbs vDisptch                        ; $A0B9
            DispAbs vIAZInit                        ; $A0BA
            DispAbs vIAZPostInit                    ; $A0BB
            DispAbs vLaunchInit                     ; $A0BC
            DispAbs vCacheFlush                     ; $A0BD
            DispAbs SYSUTIL                         ; $A0BE
            DispAbs VLG2PHYS                        ; $A0BF
            DispAbs vFlushCache                     ; $A0C0
            DispAbs vGetBlock                       ; $A0C1
            DispAbs vMarkBlock                      ; $A0C2
            DispAbs vRelBlock                       ; $A0C3
            DispAbs vTrashBlocks                    ; $A0C4
            DispAbs vTrashVBlks                     ; $A0C5
            DispAbs vCacheWrIP                      ; $A0C6
            DispAbs vCacheRdIP                      ; $A0C7
            DispAbs VBASICIO                        ; $A0C8
            DispAbs VRDBLOCKS                       ; $A0C9
            DispAbs VWRBLOCKS                       ; $A0CA
            DispAbs VSETUPTAGS                      ; $A0CB
            DispAbs vBTClose                        ; $A0CC
            DispAbs vBTDelete                       ; $A0CD
            DispAbs VBTFLUSH                        ; $A0CE
            DispAbs vBTGetRecord                    ; $A0CF
            DispAbs VBTINSERT                       ; $A0D0
            DispAbs VBTOPEN                         ; $A0D1
            DispAbs vBTSearch                       ; $A0D2
            DispAbs vBTUpdate                       ; $A0D3
            DispAbs vGetNode                        ; $A0D4
            DispAbs vRelNode                        ; $A0D5
            DispAbs vAllocNode                      ; $A0D6
            DispAbs vFreeNode                       ; $A0D7
            DispAbs vExtBTFile                      ; $A0D8
            DispAbs vDeAllocFile                    ; $A0D9
            DispAbs vExtendFile                     ; $A0DA
            DispAbs vTruncateFile                   ; $A0DB
            DispAbs vCMSetUp                        ; $A0DC
            DispBad                                 ; $A0DD _PPC
            DispAbs vDtrmV1                         ; $A0DE
            DispAbs vBlkAlloc                       ; $A0DF
            DispAbs VBLKDEALLOC                     ; $A0E0
            DispAbs vFileOpen                       ; $A0E1
            DispAbs vPermssnChk                     ; $A0E2
            DispAbs vFndFilName                     ; $A0E3
            DispAbs vRfNCall                        ; $A0E4
            DispAbs vAdjEOF                         ; $A0E5
            DispAbs vPixel2Char                     ; $A0E6
            DispAbs vChar2Pixel                     ; $A0E7
            DispBad                                 ; $A0E8
            DispAbs vFileClose                      ; $A0E9
            DispAbs vFileRead                       ; $A0EA
            DispAbs vFileWrite                      ; $A0EB
            DispBad                                 ; $A0EC
            DispAbs VUPDALTMDB                      ; $A0ED
            DispAbs vCkExtFS                        ; $A0EE
            DispAbs vDtrmV3                         ; $A0EF
            DispAbs vBMChk                          ; $A0F0
            DispAbs vTstMod                         ; $A0F1
            DispAbs VLOCCREC                        ; $A0F2
            DispAbs vTreeSearch                     ; $A0F3
            DispAbs vMapFBlock                      ; $A0F4
            DispAbs vXFSearch                       ; $A0F5
            DispAbs vReadBM                         ; $A0F6
            DispAbs DoEject                         ; $A0F7
            DispAbs vSegStack                       ; $A0F8
            DispAbs vSuperLoad                      ; $A0F9
            DispAbs vCmpFrm                         ; $A0FA
            DispAbs vNewMap                         ; $A0FB
            DispAbs vCheckLoad                      ; $A0FC
            DispAbs XTrimMeasure                    ; $A0FD
            DispAbs XFINDWORD                       ; $A0FE
            DispAbs XFINDLINE                       ; $A0FF
            dc.w    0                               ; End of table

            EVEN
