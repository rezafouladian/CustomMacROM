PONE:
            dc.l    $3FFF0000,$80000000,$00000000  ; 10 ^ 0
MZERO:
            dc.w    $8000,0
MPIBY2:
            dc.l    $BFFF0000,$C90FDAA2,$2168C235  ; -PI/2
            dc.l    $00000000                      ; added <4/9/91, JPO>				<T3>
QNAN:
            dc.l    $7FFF0000,$FFFFFFFF,$FFFFFFFF,$00000000 ; added <4/9/91, JPO>			<T3>
tblpre:
            dc.w    smovcr-tblpre
            dc.w    smovcr-tblpre
            dc.w    smovcr-tblpre
            dc.w    smovcr-tblpre
            dc.w    smovcr-tblpre
            dc.w    smovcr-tblpre
            dc.w    smovcr-tblpre
            dc.w    smovcr-tblpre
            dc.w    sint-tblpre
            dc.w    szero-tblpre
            dc.w    sinf-tblpre
            dc.w    src_nan-tblpre
            dc.w    sintd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    ssinh-tblpre
            dc.w    szero-tblpre
            dc.w    sinf-tblpre
            dc.w    src_nan-tblpre
            dc.w    ssinhd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    sintrz-tblpre
            dc.w    szero-tblpre
            dc.w    sinf-tblpre
            dc.w    src_nan-tblpre
            dc.w    snzrinx-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    sslognp1-tblpre
            dc.w    szero-tblpre
            dc.w    sopr_inf-tblpre
            dc.w    src_nan-tblpre
            dc.w    slognp1d-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    setoxm1-tblpre
            dc.w    szero-tblpre
            dc.w    setoxm1i-tblpre
            dc.w    src_nan-tblpre
            dc.w    setoxm1d-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    stanh-tblpre
            dc.w    szero-tblpre
            dc.w    sone-tblpre
            dc.w    src_nan-tblpre
            dc.w    stanhd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    satan-tblpre
            dc.w    szero-tblpre
            dc.w    spi_2-tblpre
            dc.w    src_nan-tblpre
            dc.w    satand-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    sasin-tblpre
            dc.w    szero-tblpre
            dc.w    t_operr-tblpre
            dc.w    src_nan-tblpre
            dc.w    sasind-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    satanh-tblpre
            dc.w    szero-tblpre
            dc.w    t_operr-tblpre
            dc.w    src_nan-tblpre
            dc.w    satanhd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    ssin-tblpre
            dc.w    szero-tblpre
            dc.w    t_operr-tblpre
            dc.w    src_nan-tblpre
            dc.w    ssind-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    stan-tblpre
            dc.w    szero-tblpre
            dc.w    t_operr-tblpre
            dc.w    src_nan-tblpre
            dc.w    stand-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    setox-tblpre
            dc.w    ld_pone-tblpre
            dc.w    szr_inf-tblpre
            dc.w    src_nan-tblpre
            dc.w    setoxd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    stwotox-tblpre
            dc.w    ld_pone-tblpre
            dc.w    szr_inf-tblpre
            dc.w    src_nan-tblpre
            dc.w    stwotoxd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    stentox-tblpre
            dc.w    ld_pone-tblpre
            dc.w    szr_inf-tblpre
            dc.w    src_nan-tblpre
            dc.w    stentoxd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    sslogn-tblpre
            dc.w    t_dz2-tblpre
            dc.w    sopr_inf-tblpre
            dc.w    src_nan-tblpre
            dc.w    sslognd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    sslog10-tblpre
            dc.w    t_dz2-tblpre
            dc.w    sopr_inf-tblpre
            dc.w    src_nan-tblpre
            dc.w    sslog10d-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    sslog2-tblpre
            dc.w    t_dz2-tblpre
            dc.w    sopr_inf-tblpre
            dc.w    src_nan-tblpre
            dc.w    sslog2d-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    scosh-tblpre
            dc.w    ld_pone-tblpre
            dc.w    ld_pinf-tblpre
            dc.w    src_nan-tblpre
            dc.w    scoshd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    sacos-tblpre
            dc.w    ld_ppi2-tblpre
            dc.w    t_operr-tblpre
            dc.w    src_nan-tblpre
            dc.w    sacosd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    scos-tblpre
            dc.w    ld_pone-tblpre
            dc.w    t_operr-tblpre
            dc.w    src_nan-tblpre
            dc.w    scosd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    sgetexp-tblpre
            dc.w    szero-tblpre
            dc.w    t_operr-tblpre
            dc.w    src_nan-tblpre
            dc.w    sgetexpd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    sgetman-tblpre
            dc.w    szero-tblpre
            dc.w    t_operr-tblpre
            dc.w    src_nan-tblpre
            dc.w    sgetmand-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    pmod-tblpre
            dc.w    pmod-tblpre
            dc.w    pmod-tblpre
            dc.w    pmod-tblpre
            dc.w    pmod-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    prem-tblpre
            dc.w    prem-tblpre
            dc.w    prem-tblpre
            dc.w    prem-tblpre
            dc.w    prem-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    pscale-tblpre
            dc.w    pscale-tblpre
            dc.w    pscale-tblpre
            dc.w    pscale-tblpre
            dc.w    pscale-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    ssincos-tblpre
            dc.w    ssincosz-tblpre
            dc.w    ssincosi-tblpre
            dc.w    ssincosnan-tblpre
            dc.w    ssincosd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    ssincos-tblpre
            dc.w    ssincosz-tblpre
            dc.w    ssincosi-tblpre
            dc.w    ssincosnan-tblpre
            dc.w    ssincosd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    ssincos-tblpre
            dc.w    ssincosz-tblpre
            dc.w    ssincosi-tblpre
            dc.w    ssincosnan-tblpre
            dc.w    ssincosd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    ssincos-tblpre
            dc.w    ssincosz-tblpre
            dc.w    ssincosi-tblpre
            dc.w    ssincosnan-tblpre
            dc.w    ssincosd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    ssincos-tblpre
            dc.w    ssincosz-tblpre
            dc.w    ssincosi-tblpre
            dc.w    ssincosnan-tblpre
            dc.w    ssincosd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    ssincos-tblpre
            dc.w    ssincosz-tblpre
            dc.w    ssincosi-tblpre
            dc.w    ssincosnan-tblpre
            dc.w    ssincosd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    ssincos-tblpre
            dc.w    ssincosz-tblpre
            dc.w    ssincosi-tblpre
            dc.w    ssincosnan-tblpre
            dc.w    ssincosd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    ssincos-tblpre
            dc.w    ssincosz-tblpre
            dc.w    ssincosi-tblpre
            dc.w    ssincosnan-tblpre
            dc.w    ssincosd-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
            dc.w    serror-tblpre
do_func:
            clr.b   (-$46,A6)
            bfextu  (-$E4,A6){0:6},D0
            cmpi.l  #$17,D0
            bne.b   not_fmovecr
            bra.w   smovcr
not_fmovecr:
            move.w  (-$E4,A6),D0
            andi.l  #$7F,D0
            cmpi.l  #$38,D0
            bge.b   serror
            bfextu  (-$E8,A6){0:3},D1
            lsl.l   #3,D0
            add.l   D1,D0
            lea     tblpre,A1
            adda.w  (0,A1,D0.w*2),A1
            lea     (-$CC,A6),A0
            move.l  (-$80,A6),D1
            andi.l  #$FF,D1
            fmove.l #0,FPCR
            jmp     (A1)
serror:
            st      (-$4C,A6)
            rts
snzrinx:
            btst    #7,(A0)
            bne.b   ld_mzinx
            bsr.w   ld_pzero
            bra.w   sub_40890AB4.L4
ld_mzinx:
            bsr.w   ld_mzero
            bra.w   sub_40890AB4.L4
szero:
            btst    #7,(A0)
            bne.w   ld_mzero
            bra.w   ld_pzero
sinf:
            btst    #7,(A0)
            bne.w   ld_minf
            bra.w   ld_pinf
sone:
            btst    #7,(A0)
            bne.w   ld_mone
            bra.w   ld_pone
spi_2:
            btst    #7,(A0)
            bne.w   ld_mpi2
            bra.w   ld_ppi2
szr_inf:
            btst    #7,(A0)
            bne.w   ld_pzero
            bra.w   ld_pinf
sopr_inf:
            btst    #7,(A0)
            bne.w   t_operr
            bra.w   ld_pinf
sslognp1:
            fmovem.x (A0),FP0
            fcmp.b  #$FF,FP0
            fbgt.w  slognp1
            fbeq.w  t_dz2
            fmove.l #0,FPSR
            bra.w   t_operr
setoxm1i:
            btst    #$7,(A0)
            bne.w   ld_mone
            bra.w   ld_pinf
sslogn:
            btst    #$7,(A0)
            bne.w   t_operr
            cmpi.w  #$3FFF,(A0)
            bne.w   slogn
            cmpi.l  #$80000000,($4,A0)
            bne.w   slogn
            tst.l   ($8,A0)
            bne.w   slogn
            fmove.b  #$0,FP0
            rts
sslognd:
            btst    #7,(A0)
            beq.w   sub_4089313C
            bra.w   t_operr
sslog10:
            btst    #7,(A0)
            bne.w   t_operr
            cmpi.w  #$3FFF,(A0)
            bne.w   slognp1.L6
            cmpi.l  #$80000000,(4,A0)
            bne.w   slognp1.L6
            tst.l   (8,A0)
            bne.w   slognp1.L6
            fmove.b #0,FP0
            rts
sslog10d:
            btst    #7,(A0)
            beq.w   slognp1.L5
            bra.w   t_operr
sslog2:
            btst    #7,(A0)
            bne.w   t_operr
            cmpi.w  #$3FFF,(A0)
            bne.w   slognp1.L9
            cmpi.l  #$80000000,(4,A0)
            bne.w   slognp1.L9
            tst.l   (8,A0)
            bne.w   slognp1.L9
            fmove.b #0,FP0
            rts
sslog2d:
            btst    #7,(A0)
            beq.w   slognp1.L7
            bra.w   t_operr
.a_4068:
            dc.w    smod-.a_4068
            dc.w    pmod.a_40B2-.a_4068
            dc.w    pmod.a_40D8-.a_4068
            dc.w    pmod.a_40AA-.a_4068
            dc.w    pmod.a_40B6-.a_4068
            dc.w    pmod.a_40B2-.a_4068
            dc.w    pmod.a_40B6-.a_4068
            dc.w    pmod.a_40AA-.a_4068
            dc.w    pmod.a_40B2-.a_4068
            dc.w    pmod.a_40B2-.a_4068
            dc.w    pmod.a_40B2-.a_4068
            dc.w    pmod.a_40AA-.a_4068
            dc.w    pmod.a_40AE-.a_4068
            dc.w    pmod.a_40AE-.a_4068
            dc.w    pmod.a_40AE-.a_4068
            dc.w    pmod.a_40AE-.a_4068
pmod:
            bfextu  (-$E8,A6){0:3},D0
            bfextu  (-$E0,A6){0:3},D1
            bclr    #$2,D0
            bclr    #$2,D1
            lsl.b   #$2,D1
            or.b    D0,D1
            lea     (sslog2d.a_4068.w,PC),A1
            adda.w  (0,A1,D1.w*2),A1
            jmp     (A1)
.a_40AA:
            bra.w   src_nan
.a_40AE:
            bra.w   dst_nan
.a_40B2:
            bra.w   t_operr
.a_40B6:
            move.b  (-$CC,A6),D1
            move.b  (-$D8,A6),D0
            eor.b   D0,D1
            btst    #$7,D1
            beq.b   .a_40CC
            bset    #$7,(-$7B,A6)
.a_40CC:
            btst    #$7,D0
            beq.w   ld_pzero
            bra.w   ld_mzero
.a_40D8:
            move.b  (-$CC,A6),D1
            move.b  (-$D8,A6),D0
            eor.b   D0,D1
            btst    #$7,D1
            beq.b   .a_40EE
            bset    #$7,(-$7B,A6)
.a_40EE:
            tst.b   (-$E0,A6)
            bpl.b   .a_40FC
            lea     (-$D8,A6),A0
            bra.w   t_resdnrm
.a_40FC:
            fmove.l (-$80,A6),FPCR
            fmove.x  (-$D8,A6),FP0
            rts
.a_410A:
            dc.w    srem-.a_410A
            dc.w    prem.a_4154-.a_410A
            dc.w    prem.a_417A-.a_410A
            dc.w    prem.a_414C-.a_410A
            dc.w    prem.a_4158-.a_410A
            dc.w    prem.a_4154-.a_410A
            dc.w    prem.a_4158-.a_410A
            dc.w    prem.a_414C-.a_410A
            dc.w    prem.a_4154-.a_410A
            dc.w    prem.a_4154-.a_410A
            dc.w    prem.a_4154-.a_410A
            dc.w    prem.a_414C-.a_410A
            dc.w    prem.a_4150-.a_410A
            dc.w    prem.a_4150-.a_410A
            dc.w    prem.a_4150-.a_410A
            dc.w    prem.a_4150-.a_410A
prem:
            bfextu  (-$E8,A6){0:3},D0
            bfextu  (-$E0,A6){0:3},D1
            bclr    #$2,D0
            bclr    #$2,D1
            lsl.b   #$2,D1
            or.b    D0,D1
            lea     (pmod.a_410A.w,PC),A1
            adda.w  (0,A1,D1.w*2),A1
            jmp     (A1)
.a_414C:
            bra.w   src_nan
.a_4150:
            bra.w   dst_nan
.a_4154:
            bra.w   t_operr
.a_4158:
            move.b  (-$CC,A6),D1
            move.b  (-$D8,A6),D0
            eor.b   D0,D1
            btst    #$7,D1
            beq.b   .a_416E
            bset    #$7,(-$7B,A6)
.a_416E:
            btst    #$7,D0
            beq.w   ld_pzero
            bra.w   ld_mzero
.a_417A:
            move.b  (-$CC,A6),D1
            move.b  (-$D8,A6),D0
            eor.b   D0,D1
            btst    #$7,D1
            beq.b   .a_4190
            bset    #$7,(-$7B,A6)
.a_4190:
            tst.b   (-$E0,A6)
            bpl.b   .a_419E
            lea     (-$D8,A6),A0
            bra.w   t_resdnrm
.a_419E:
            fmove.l (-$80,A6),FPCR
            fmove.x  (-$D8,A6),FP0
            rts
.a_41AC:
            dc.w    sscale-.a_41AC
            dc.w    sscale-.a_41AC
            dc.w    pscale.a_41EE-.a_41AC
            dc.w    pscale.a_4210-.a_41AC
            dc.w    pscale.a_41F6-.a_41AC
            dc.w    pscale.a_41F6-.a_41AC
            dc.w    pscale.a_41EE-.a_41AC
            dc.w    pscale.a_4210-.a_41AC
            dc.w    pscale.a_4204-.a_41AC
            dc.w    pscale.a_4204-.a_41AC
            dc.w    pscale.a_41EE-.a_41AC
            dc.w    pscale.a_4210-.a_41AC
            dc.w    pscale.a_41F2-.a_41AC
            dc.w    pscale.a_41F2-.a_41AC
            dc.w    pscale.a_41F2-.a_41AC
            dc.w    pscale.a_41F2-.a_41AC
pscale:
            bfextu  (-$E8,A6){0:3},D0
            bfextu  (-$E0,A6){0:3},D1
            bclr    #$2,D0
            bclr    #$2,D1
            lsl.b   #$2,D1
            or.b    D0,D1
            lea     (prem.a_41AC.w,PC),A1
            adda.w  (0,A1,D1.w*2),A1
            jmp     (A1)
.a_41EE:
            bra.w   t_operr
.a_41F2:
            bra.w   dst_nan
.a_41F6:
            btst    #$7,(-$D8,A6)
            beq.w   ld_pzero
            bra.w   ld_mzero
.a_4204:
            btst    #$7,(-$D8,A6)
            beq.b   ld_pinf
            bra.w   ld_minf
.a_4210:
            bra.w   src_nan
ssincosz:
            btst    #$7,(-$CC,A6)
            beq.b   .a_4224
            fmove.s  (MZERO.w,PC),FP0
            bra.b   .a_422A
.a_4224:
            fmove.b  #$0,FP0
.a_422A:
            fmovem.x (PONE.w,PC),FP1
            bra.w   ssincos.a_51D4
ssincosi:
            fmove.x  (QNAN.w,PC),FP1
            bsr.w   ssincos.a_51D4
            bra.w   t_operr
ssincosnan:
            move.l  (-$CC,A6),(-$74,A6)
            move.l  (-$C8,A6),(-$70,A6)
            move.l  (-$C4,A6),(-$6C,A6)
            bset    #$6,(-$70,A6)
            fmovem.x (-$74,A6),FP1
            bsr.w   ssincos.a_51D4
            bra.w   src_nan
ld_ppi2:
            fmove.x PIBY2,FP0
            bra.w   sub_40890AB4.L4
ld_mpi2:
            fmove.x MPIBY2,FP0
            ori.l   #$8000000,(-$7C,A6)
            bra.w   sub_40890AB4.L4
ld_pinf:
            fmove.s #"$7F800000",FP0
            ori.l   #$2000000,(-$7C,A6)
            rts
ld_minf:
            fmove.s #"$FF800000",FP0
            ori.l   #$A000000,(-$7C,A6)
            rts
ld_pone:
            fmove.x PONE,FP0
            rts
ld_mone:
            fmove.b #$FF,FP0
            ori.l   #$8000000,(-$7C,A6)
            rts
ld_pzero:
            fmove.b #0,FP0
            ori.l   #$4000000,(-$7C,A6)
            rts
ld_mzero:
            fmove.s MZERO,FP0
            ori.l   #$C000000,(-$7C,A6)
            rts
