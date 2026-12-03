.L4:
            dc.l    $7FFF0000,$00000000,$00000000,$00000000
.L5:
            dc.l    $7FFE0000,$FFFFFFFF,$FFFFFFFF,$00000000
.L8:
            dc.l    $407E0000,$FFFFFF00,$00000000,$00000000
.L6:
            dc.l    $43FE0000,$FFFFFFFF,$FFFFF800,$00000000
.L7:                                    ; tblovfl
            dc.w    sub_408904E2.EXT_RN-.L7
            dc.w    sub_408904E2.EXT_RZ-.L7
            dc.w    sub_408904E2.EXT_RM-.L7
            dc.w    sub_408904E2.EXT_RP-.L7
            dc.w    sub_408904E2.SGL_RN-.L7
            dc.w    sub_408904E2.SGL_RZ-.L7
            dc.w    sub_408904E2.SGL_RM-.L7
            dc.w    sub_408904E2.SGL_RP-.L7
            dc.w    sub_408904E2.DBL_RN-.L7
            dc.w    sub_408904E2.DBL_RZ-.L7
            dc.w    sub_408904E2.DBL_RM-.L7
            dc.w    sub_408904E2.DBL_RP-.L7
            dc.w    sub_408904E2.error-.L7
            dc.w    sub_408904E2.error-.L7
            dc.w    sub_408904E2.error-.L7
            dc.w    sub_408904E2.error-.L7
ovf_r_k:
            lea     (-$CC,A6),A0
            bclr    #7,(-$CC,A6)
            sne     (-$CA,A6)
            tst.b   (-$47,A6)
            beq.b   .L1
            btst    #6,(-$E3,A6)
            beq.b   .L1
            moveq   #1,D0
            btst    #2,(-$E3,A6)
            beq.b   sub_408904E2
            addq.l  #1,D0
            bra.b   sub_408904E2
.L1:
            bfextu  (-$7D,A6){0:2},D0
            bra.b   sub_408904E2
ovf_r_x2:
            btst    #1,(-$DC,A6)
            beq.b   .L4
            move.w  (-$F0,A6),D0
            andi.w  #$7F,D0
            btst    #6,D0
            beq.b   .L2
            btst    #5,D0
            beq.b   .L1
            moveq   #2,D0
            bra.b   sub_408904E2
.L1:
            moveq   #1,D0
            bra.b   sub_408904E2
.L2:
            cmpi.w  #$30,D0
            beq.b   .L3
            cmpi.w  #$33,D0
            bne.b   .L6
.L3:
            moveq   #0,D0
            bra.b   sub_408904E2
.L4:
            move.w  (-$E4,A6),D0
            andi.l  #$44,D0
            btst    #6,D0
            beq.b   .L6
            addq.l  #1,D0
            btst    #2,D0
            beq.b   .L5
            addq.l  #1,D0
.L5:
            andi.b  #3,D0
            bra.b   sub_408904E2
.L6:
            bfextu  (-$7D,A6){0:2},D0
            bra.b   sub_408904E2
sub_408904DE:
            bsr.w   sub_40890674
sub_408904E2:
            lsl.l   #2,D0
            bfextu  (-$7D,A6){2:2},D1
            or.l    D1,D0
            lea     sub_40890392.L7,A1
            adda.w  (0,A1,D0.w*2),A1
            jmp     (A1)
.EXT_RN:
            lea     sub_40890392.L4,A1
            bset    #1,(-$7C,A6)
            bra.w   .L5
.EXT_RZ:
            lea     sub_40890392.L5,A1
            bra.w   .L5
.EXT_RM:
            tst.b   (2,A0)
            beq.b   .L1
            lea     sub_40890392.L4,A1
            ori.l   #$A000000,(-$7C,A6)
            bra.w   .L6
.L1:
            lea     sub_40890392.L5,A1
            bra.w   .L6
.EXT_RP:
            tst.b   (2,A0)
            beq.b   .L2
            lea     sub_40890392.L5,A1
            bset    #3,(-$7C,A6)
            bra.w   .L6
.L2:
            lea     sub_40890392.L4,A1
            bset    #1,(-$7C,A6)
            bra.w   .L6
.DBL_RN:
            lea     sub_40890392.L4,A1
            bset    #1,(-$7C,A6)
            bra.w   .L5
.DBL_RZ:
            lea     sub_40890392.L6,A1
            bra.w   .L5
.DBL_RM:
            tst.b   (2,A0)
            beq.b   .L3
            lea     sub_40890392.L4,A1
            ori.l   #$A000000,(-$7C,A6)
            bra.b   .L6
.L3:
            lea     sub_40890392.L6,A1
            bra.b   .L6
.DBL_RP:
            tst.b   (2,A0)
            beq.b   .L4
            lea     sub_40890392.L6,A1
            bset    #3,(-$7C,A6)
            bra.b   .L6
.L4:
            lea     sub_40890392.L4,A1
            bset    #1,(-$7C,A6)
            bra.b   .L6
.SGL_RN:
            lea     sub_40890392.L4,A1
            bset    #1,(-$7C,A6)
            bra.b   .L5
.SGL_RZ:
            lea     sub_40890392.L8(PC),A1
            bra.b   .L5
.SGL_RM:
            tst.b   (2,A0)
            beq.b   .L7
            lea     sub_40890392.L4,A1
            ori.l   #$A000000,(-$7C,A6)
            bra.b   .L6
.L7:
            lea     sub_40890392.L8(PC),A1
            bra.b   .L6
.SGL_RP:
            tst.b   (2,A0)
            beq.b   .L8
            lea     sub_40890392.L8(PC),A1
            bset    #3,(-$7C,A6)
            bra.b   .L6
.L8:
            lea     sub_40890392.L4,A1
            bset    #1,(-$7C,A6)
            bra.b   .L6
.L5:
            tst.b   (2,A0)
            beq.b   .L6
            bset    #3,(-$7C,A6)
.L6:
            move.w  (A1),(A0)
            move.l  (4,A1),(4,A0)
            move.l  (8,A1),(8,A0)
            rts
.error:
            rts
sub_40890602:
            bsr.b   g_opcls
            cmpi.w  #3,D0
            bne.b   .L1
            bsr.b   sub_40890674
            rts
.L1:
            btst    #1,(-$DC,A6)
            beq.b   .L3
            move.l  (-$F0,A6),D0
            bfextu  D0{9:2},D0
            btst    #1,D0
            beq.b   .L5
            cmpi.l  #2,D0
            beq.b   .L2
            moveq   #2,D0
            rts
.L2:
            moveq   #1,D0
            rts
.L3:
            move.w  (-$E4,A6),D0
            andi.l  #$44,D0
            btst    #6,D0
            beq.b   .L5
            addq.l  #1,D0
            btst    #2,D0
            beq.b   .L4
            addq.l  #1,D0
.L4:
            andi.b  #3,D0
            rts
.L5:
            move.l  (-$80,A6),D0
            bfextu  D0{24:2},D0
            rts
g_opcls:
            btst    #1,(-$DC,A6)
            beq.b   .L1
            moveq   #0,D0
            rts
.L1:
            move.l  (-$E4,A6),D0
            bfextu  D0{0:3},D0
            rts
sub_40890674:
            btst    #1,(-$DC,A6)
            beq.b   .L1
            moveq   #0,D0
            rts
.L1:
            move.l  (-$E4,A6),D0
            bfextu  D0{3:3},D0
            cmpi.b  #1,D0
            bne.b   .L2
            moveq   #1,D0
            rts
.L2:
            cmpi.b  #5,D0
            bne.b   .L3
            moveq   #2,D0
            rts
.L3:
            moveq   #0,D0
            rts
.L4:
            dc.l    $00000000,$00000000,$00000000,$00000000
.L9:
            dc.l    $3F810000,$00000000,$00000000,$00000000
.L5:
            dc.l    $3C010000,$00000000,$00000000,$00000000
.L6:
            dc.l    $00000000,$00000000,$00000001,$00000000
.L10:
            dc.l    $3F810000,$00000100,$00000000,$00000000
.L7:
            dc.l    $3C010000,$00000000,$00000800,$00000000
.L8:                                    ; tblunf
            dc.w    sub_40890720.uEXT_RN-.L8
            dc.w    sub_40890720.uEXT_RZ-.L8
            dc.w    sub_40890720.uEXT_RM-.L8
            dc.w    sub_40890720.uEXT_RP-.L8
            dc.w    sub_40890720.uSGL_RN-.L8
            dc.w    sub_40890720.uSGL_RZ-.L8
            dc.w    sub_40890720.uSGL_RM-.L8
            dc.w    sub_40890720.uSGL_RP-.L8
            dc.w    sub_40890720.uDBL_RN-.L8
            dc.w    sub_40890720.uDBL_RZ-.L8
            dc.w    sub_40890720.uDBL_RM-.L8
            dc.w    sub_40890720.uDBL_RP-.L8
            dc.w    sub_40890720.uDBL_RN-.L8
            dc.w    sub_40890720.uDBL_RZ-.L8
            dc.w    sub_40890720.uDBL_RM-.L8
            dc.w    sub_40890720.uDBL_RP-.L8
sub_40890720:
            lsl.l   #2,D0
            bfextu  (-$7D,A6){2:2},D1
            or.l    D1,D0
            lea     sub_40890674.L8,A1
            adda.w  (0,A1,D0.w*2),A1
            jmp     (A1)
.uEXT_RN:
            lea     sub_40890674.L4,A1
            bset    #2,(-$7C,A6)
            bra.w   .L5
.uEXT_RZ:
            lea     sub_40890674.L4,A1
            bset    #2,(-$7C,A6)
            bra.w   .L5
.uEXT_RM:
            tst.b   (2,A0)
            beq.b   .L1
            lea     sub_40890674.L6,A1
            bset    #3,(-$7C,A6)
            bra.w   .L6
.L1:
            lea     sub_40890674.L4,A1
            bset    #2,(-$7C,A6)
            bra.w   .L6
.uEXT_RP:
            tst.b   (2,A0)
            beq.b   .L2
            lea     sub_40890674.L4,A1
            ori.l   #$C000000,(-$7C,A6)
            bra.w   .L6
.L2:
            lea     sub_40890674.L6,A1
            bra.w   .L6
.uDBL_RN:
            lea     sub_40890674.L5,A1
            bset    #2,(-$7C,A6)
            bra.w   .L5
.uDBL_RZ:
            lea     sub_40890674.L5,A1
            bset    #2,(-$7C,A6)
            bra.w   .L5
.uDBL_RM:
            tst.b   (2,A0)
            beq.b   .L3
            lea     sub_40890674.L7,A1
            bset    #3,(-$7C,A6)
            bra.w   .L6
.L3:
            lea     sub_40890674.L5,A1
            bset    #2,(-$7C,A6)
            bra.b   .L6
.uDBL_RP:
            tst.b   (2,A0)
            beq.b   .L4
            lea     sub_40890674.L5,A1
            ori.l   #$C000000,(-$7C,A6)
            bra.b   .L6
.L4:
            lea     sub_40890674.L7,A1
            bra.b   .L6
.uSGL_RN:
            lea     sub_40890674.L9(PC),A1
            bset    #2,(-$7C,A6)
            bra.b   .L5
.uSGL_RZ:
            lea     sub_40890674.L9(PC),A1
            bset    #2,(-$7C,A6)
            bra.b   .L5
.uSGL_RM:
            tst.b   (2,A0)
            beq.b   .L8
            lea     sub_40890674.L10(PC),A1
            bset    #3,(-$7C,A6)
            bra.b   .L6
.L8:
            lea     sub_40890674.L9(PC),A1
            bset    #2,(-$7C,A6)
            bra.b   .L6
.uSGL_RP:
            tst.b   (2,A0)
            beq.b   .L9
            lea     sub_40890674.L9(PC),A1
            ori.l   #$C000000,(-$7C,A6)
            bra.b   .L6
.L9:
            lea     sub_40890674.L10(PC),A1
            bra.b   .L6
.L5:
            tst.b   (2,A0)
            beq.b   .L6
            bset    #3,(-$7C,A6)
.L6:
            move.w  (A1),(A0)
            move.l  (4,A1),(4,A0)
            move.l  (8,A1),(8,A0)
            rts
.L7:                                    ; pregdst
            dc.w    sub_40890882.byte_d0-.L7
            dc.w    sub_40890882.byte_d1-.L7
            dc.w    sub_40890882.byte_d2-.L7
            dc.w    sub_40890882.byte_d3-.L7
            dc.w    sub_40890882.byte_d4-.L7
            dc.w    sub_40890882.byte_d5-.L7
            dc.w    sub_40890882.byte_d6-.L7
            dc.w    sub_40890882.byte_d7-.L7
            dc.w    sub_40890882.word_d0-.L7
            dc.w    sub_40890882.word_d1-.L7
            dc.w    sub_40890882.word_d2-.L7
            dc.w    sub_40890882.word_d3-.L7
            dc.w    sub_40890882.word_d4-.L7
            dc.w    sub_40890882.word_d5-.L7
            dc.w    sub_40890882.word_d6-.L7
            dc.w    sub_40890882.word_d7-.L7
            dc.w    sub_40890882.long_d0-.L7
            dc.w    sub_40890882.long_d1-.L7
            dc.w    sub_40890882.long_d2-.L7
            dc.w    sub_40890882.long_d3-.L7
            dc.w    sub_40890882.long_d4-.L7
            dc.w    sub_40890882.long_d5-.L7
            dc.w    sub_40890882.long_d6-.L7
            dc.w    sub_40890882.long_d7-.L7
sub_40890882:
            lea     sub_40890720.L7,A0
            adda.w  (0,A0,D1.w*2),A0
            jmp     (A0)
.byte_d0:
            move.b  (-$54,A6),(-$BD,A6)
            rts
.byte_d1:
            move.b  (-$54,A6),(-$B9,A6)
            rts
.byte_d2:
            move.b  (-$54,A6),D2
            rts
.byte_d3:
            move.b  (-$54,A6),D3
            rts
.byte_d4:
            move.b  (-$54,A6),D4
            rts
.byte_d5:
            move.b  (-$54,A6),D5
            rts
.byte_d6:
            move.b  (-$54,A6),D6
            rts
.byte_d7:
            move.b  (-$54,A6),D7
            rts
.word_d0:
            move.w  (-$54,A6),(-$BE,A6)
            rts
.word_d1:
            move.w  (-$54,A6),(-$BA,A6)
            rts
.word_d2:
            move.w  (-$54,A6),D2
            rts
.word_d3:
            move.w  (-$54,A6),D3
            rts
.word_d4:
            move.w  (-$54,A6),D4
            rts
.word_d5:
            move.w  (-$54,A6),D5
            rts
.word_d6:
            move.w  (-$54,A6),D6
            rts
.word_d7:
            move.w  (-$54,A6),D7
            rts
.long_d0:
            move.l  (-$54,A6),(-$C0,A6)
            rts
.long_d1:
            move.l  (-$54,A6),(-$BC,A6)
            rts
.long_d2:
            move.l  (-$54,A6),D2
            rts
.long_d3:
            move.l  (-$54,A6),D3
            rts
.long_d4:
            move.l  (-$54,A6),D4
            rts
.long_d5:
            move.l  (-$54,A6),D5
            rts
.long_d6:
            move.l  (-$54,A6),D6
            rts
.long_d7:
            move.l  (-$54,A6),D7
            rts
